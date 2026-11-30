#!/bin/bash
# Downloads Chromium (if needed) and checks out the exact commit Port is
# based on, on a new branch called "port".
#
# Usage: scripts/setup.sh
# Set CHROMIUM_DIR to use a folder other than ~/chromium.
set -euo pipefail

PORT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CHROMIUM_DIR="${CHROMIUM_DIR:-$HOME/chromium}"
COMMIT="$(cat "$PORT_DIR/CHROMIUM_COMMIT")"

if ! command -v fetch >/dev/null; then
  echo "depot_tools isn't on your PATH. See the README for how to install it."
  exit 1
fi
if ! command -v git-lfs >/dev/null; then
  echo "Git LFS is missing. Run: brew install git-lfs && git lfs install"
  exit 1
fi

if [ ! -d "$CHROMIUM_DIR/src" ]; then
  echo "Downloading Chromium into $CHROMIUM_DIR (this takes a while)..."
  mkdir -p "$CHROMIUM_DIR"
  cd "$CHROMIUM_DIR"
  fetch --no-history chromium
fi

cd "$CHROMIUM_DIR/src"

if git show-ref --verify --quiet refs/heads/port; then
  echo "A 'port' branch already exists in $CHROMIUM_DIR/src."
  echo "Setup has already been done. Use scripts/apply.sh or scripts/build.sh."
  exit 1
fi

echo "Checking out Chromium commit $COMMIT..."
git fetch --depth=1 origin "$COMMIT"
git checkout -b port "$COMMIT"
gclient sync -D

echo "Done. Next: scripts/apply.sh, then scripts/build.sh"
