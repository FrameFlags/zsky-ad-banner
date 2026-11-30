#!/usr/bin/env bash
# Regenerate banner.png from the deterministic HTML/SVG design source.
set -euo pipefail
cd "$(dirname "$0")/.."
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
"$CHROME" --headless=new --disable-gpu --no-sandbox --hide-scrollbars \
  --force-device-scale-factor=2 --window-size=1200,150 \
  --screenshot="$(pwd)/banner.png" "file://$(pwd)/design/banner.html"
sips -g pixelWidth -g pixelHeight banner.png
