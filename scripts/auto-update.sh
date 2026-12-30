#!/usr/bin/env bash
# 每天由 launchd 调用（见 auto-update-on.sh）：拉最新的仓库，再装到本机。
set -euo pipefail
cd "$(dirname "$0")/.."
trap 'osascript -e "display notification \"看日志 ~/Library/Logs/claude-config-update.log\" with title \"Claude 自动更新没成功\"" || true' ERR
echo "== $(date '+%F %T')"
# 仓库里有没提交的改动，或不在 main 上，就不碰它，只报一声
[ "$(git branch --show-current)" = main ]
[ -z "$(git status --porcelain)" ]
# 后台任务不会自己走系统代理，直连 GitHub 很慢；系统里开着代理就用上
proxy=$(scutil --proxy | awk '$1=="HTTPSEnable"{e=$3} $1=="HTTPSProxy"{h=$3} $1=="HTTPSPort"{p=$3} END{if(e==1) print "http://" h ":" p}')
if [ -n "$proxy" ]; then export HTTPS_PROXY="$proxy" HTTP_PROXY="$proxy"; fi
git pull --ff-only
scripts/update-local.sh
echo "== 更新完成"
