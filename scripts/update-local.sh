#!/usr/bin/env bash
# 在自己电脑上跑：把本仓库的 skill、agent 装到本机，插件全部升到最新。
# 每天自动跑（见 auto-update-on.sh），也可以手动跑。跑完新开的会话才生效。
set -euo pipefail
cd "$(dirname "$0")/.."
conf=${CLAUDE_CONFIG_DIR:-$HOME/.claude}

# 网络偶尔会断，最多试 3 次；提示走 stderr，不混进 $(...) 的结果
retry() {
  local n
  for n in 1 2 3; do
    "$@" && return
    [ "$n" = 3 ] || { echo "第 $n 次失败，5 秒后重试：$*" >&2; sleep 5; }
  done
  return 1
}

mkdir -p "$conf/skills" "$conf/agents"
for s in skills/*/; do
  s=$(basename "$s")
  # 自己写的以本机为准，不让仓库里的旧版本盖掉
  case $s in ui-rules | review-rules) [ ! -e "$conf/skills/$s" ] || continue ;; esac
  mkdir -p "$conf/skills/$s"
  cp -R "skills/$s/." "$conf/skills/$s/"
done
cp agents/*.md "$conf/agents/"

# OMC 固定在 npm 上的最新正式版（main 分支可能是没发布的半成品）
ver=$(retry npm view oh-my-claude-sisyphus version)
for f in bridge/cli.cjs dist/index.js; do
  retry curl -fsSI -o /dev/null "https://raw.githubusercontent.com/Yeachan-Heo/oh-my-claudecode/v$ver/$f" ||
    { echo "OMC v$ver 缺 $f，或网络不通，先不升级插件" >&2; exit 1; }
done
node - "v$ver" "$conf/settings.json" "$conf/plugins/known_marketplaces.json" <<'JS'
const fs = require("fs");
const [ref, settings, known] = process.argv.slice(2);
for (const [file, pick] of [
  [settings, (d) => d.extraKnownMarketplaces?.omc],
  [known, (d) => d.omc],
]) {
  if (!fs.existsSync(file)) continue;
  const data = JSON.parse(fs.readFileSync(file, "utf8"));
  const source = pick(data)?.source;
  if (!source || source.ref === ref) continue;
  source.ref = ref;
  fs.copyFileSync(file, file + ".bak");
  fs.writeFileSync(file, JSON.stringify(data, null, 2) + "\n");
}
JS

# 一个一个来：四个一起下会互相抢网速，超过默认的 2 分钟就全断
export CLAUDE_CODE_PLUGIN_GIT_TIMEOUT_MS=600000
failed=0
try() { retry "$@" || { echo "警告：没成功：$*" >&2; failed=1; }; }
for p in oh-my-claudecode@omc ponytail@ponytail taste-skill@taste-skill swift-lsp@claude-plugins-official; do
  try claude plugin marketplace update "${p#*@}"
  try claude plugin update "$p"
done
# 审查大改动时用来列文件；它自己的后台升级在 review-rules 里关了，在这里升
try npm install -g --no-audit --no-fund @alibaba-group/open-code-review@latest
claude plugin list
exit "$failed"
