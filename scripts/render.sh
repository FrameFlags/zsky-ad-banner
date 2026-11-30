#!/usr/bin/env bash
# Regenerate banner.png from the deterministic HTML/SVG design source.
set -euo pipefail
cd "$(dirname "$0")/.."
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
SOURCE="${1:-design/banner-pro.html}"
OUTPUT="${2:-banner.png}"
"$CHROME" --headless=new --disable-gpu --no-sandbox --hide-scrollbars \
  --force-device-scale-factor=2 --window-size=1200,150 \
  --screenshot="$(pwd)/$OUTPUT" "file://$(pwd)/$SOURCE"
sips -g pixelWidth -g pixelHeight banner.png
