#!/usr/bin/env sh
# 修改 telegram-guide-logo.svg 後執行，重新產生 OG 分享圖與 apple-touch-icon。
# 需要 Chrome；可用 CHROME 環境變數指定路徑。
set -e
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/c/Program Files/Google/Chrome/Application/chrome.exe}"
ROOT="$(pwd -W 2>/dev/null || pwd)"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
  --window-size=1200,630 --screenshot="$ROOT/assets/images/og-cover.png" "file:///$ROOT/scripts/og-cover.html"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
  --window-size=180,180 --screenshot="$ROOT/assets/images/apple-touch-icon.png" "file:///$ROOT/scripts/apple-touch-icon.html"
