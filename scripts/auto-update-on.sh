#!/usr/bin/env bash
# 在自己电脑上跑一次：以后每天 12:30 自动更新（电脑睡着就等醒来再跑）。
# 日志在 ~/Library/Logs/claude-config-update.log；没更新成功会弹通知。
# 关掉：launchctl bootout gui/$(id -u)/claude-config-update && rm ~/Library/LaunchAgents/claude-config-update.plist
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
plist="$HOME/Library/LaunchAgents/claude-config-update.plist"
mkdir -p "$HOME/Library/LaunchAgents" "$HOME/Library/Logs"
cat > "$plist" <<XML
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>claude-config-update</string>
  <key>ProgramArguments</key><array>
    <string>/bin/bash</string><string>$repo/scripts/auto-update.sh</string>
  </array>
  <key>EnvironmentVariables</key><dict>
    <key>PATH</key><string>$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin</string>
  </dict>
  <key>StartCalendarInterval</key><dict><key>Hour</key><integer>12</integer><key>Minute</key><integer>30</integer></dict>
  <key>StandardOutPath</key><string>$HOME/Library/Logs/claude-config-update.log</string>
  <key>StandardErrorPath</key><string>$HOME/Library/Logs/claude-config-update.log</string>
</dict></plist>
XML
plutil -lint "$plist"
launchctl bootout "gui/$(id -u)/claude-config-update" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$plist"
echo "已打开自动更新"
