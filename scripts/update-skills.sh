#!/usr/bin/env bash
# 从上游更新 skills/ 里已有的 skill。只更新，不新增、不删除。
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
sync affaan-m/everything-claude-code skills \
  make-interfaces-feel-better frontend-design-direction accessibility \
  strategic-compact liquid-glass-design
sync mattpocock/skills skills/productivity grill-me grilling

# design-md 的 SKILL.md 是自己写的，只更新已有品牌的 references
git clone -q --depth 1 https://github.com/VoltAgent/awesome-design-md "$tmp/repo"
for f in skills/design-md/references/*.md; do
  b=$(basename "$f" .md)
  if [ -f "$tmp/repo/design-md/$b/DESIGN.md" ]; then
    cp "$tmp/repo/design-md/$b/DESIGN.md" "$f"
  else
    echo "警告：awesome-design-md 里没有 $b 了，保留现有版本" >&2
  fi
done

git status --short skills
