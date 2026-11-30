#!/bin/bash
# Builds Port. Creates the build config on the first run.
#
# Usage: scripts/build.sh
# Set CHROMIUM_DIR to use a folder other than ~/chromium.
set -euo pipefail

CHROMIUM_DIR="${CHROMIUM_DIR:-$HOME/chromium}"
OUT=out/Default

cd "$CHROMIUM_DIR/src"

if [ ! -f "$OUT/args.gn" ]; then
  echo "Creating build config in $OUT..."
  mkdir -p "$OUT"
  cat > "$OUT/args.gn" <<'EOF'
is_debug = false
is_component_build = true
symbol_level = 0
enable_nacl = false
EOF
  gn gen "$OUT"
fi

caffeinate -i autoninja -C "$OUT" chrome

echo
echo "Run Port with: $CHROMIUM_DIR/src/$OUT/Port.app/Contents/MacOS/Port"
