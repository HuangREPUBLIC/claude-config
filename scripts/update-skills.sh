#!/usr/bin/env bash
# 从上游更新 skills/、agents/ 里已有的内容。不新增、不删除 skill（design-md 里的品牌会新增）。
# 跑完用 git diff 看改了什么，再提交。
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# 用法：sync <仓库> <上游目录> <skill>...
sync() {
  local repo=$1 dir=$2 s src
  shift 2
  git clone -q --depth 1 "https://github.com/$repo" "$tmp/repo"
  for s in "$@"; do
    src="$tmp/repo/$dir/$s"
    if [ -f "$src/SKILL.md" ]; then
      rm -rf "skills/$s"
      cp -R "$src" "skills/$s"
    else
      echo "警告：$repo 里没有 $dir/$s 了，保留现有版本" >&2
    fi
  done
  rm -rf "$tmp/repo"
}

sync emilkowalski/skills skills \
  animation-vocabulary apple-design emil-design-eng find-animation-opportunities \
  improve-animations pick-ui-library review-animations write-swift mobile-native
# 上游把这两个设成只能手动调用，去掉才能自动分配
for s in pick-ui-library review-animations; do
  sed '/^disable-model-invocation: true$/d' "skills/$s/SKILL.md" > "$tmp/skill.md"
  cat "$tmp/skill.md" > "skills/$s/SKILL.md"
done
sync affaan-m/everything-claude-code skills \
  make-interfaces-feel-better frontend-design-direction accessibility \
  strategic-compact liquid-glass-design
sync mattpocock/skills skills/productivity grill-me grilling

# design-md 的 SKILL.md 是自己写的：references 跟上游同步，新品牌自动加进索引表
git clone -q --depth 1 https://github.com/VoltAgent/awesome-design-md "$tmp/repo"
python3 scripts/update-design-md.py "$tmp/repo/design-md" skills/design-md

rm -rf "$tmp/repo"

# agent 的 name、color 是自己改过的，保留；其余跟上游
git clone -q --depth 1 https://github.com/msitarzewski/agency-agents "$tmp/repo"
agent() {
  local dst="agents/$1.md" src="$tmp/repo/$2"
  if [ ! -f "$src" ]; then
    echo "警告：agency-agents 里没有 $2 了，保留现有版本" >&2
    return
  fi
  awk -v name="$(grep -m1 '^name:' "$dst")" -v color="$(grep -m1 '^color:' "$dst")" '
    /^---$/ { fence++ }
    fence == 1 && /^name:/ { print name; next }
    fence == 1 && /^color:/ { print color; next }
    { print }' "$src" > "$tmp/agent.md"
  cat "$tmp/agent.md" > "$dst"
}
agent product-manager product/product-manager.md
agent ux-researcher design/design-ux-researcher.md
agent persona-walkthrough design/design-persona-walkthrough.md

git status --short skills agents
