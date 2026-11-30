#!/bin/bash
# Applies every patch in patches/ to the Chromium checkout, in order.
#
# Usage: scripts/apply.sh
# Set CHROMIUM_DIR to use a folder other than ~/chromium.
set -euo pipefail

PORT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CHROMIUM_DIR="${CHROMIUM_DIR:-$HOME/chromium}"

cd "$CHROMIUM_DIR/src"

if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
  echo "Chromium has uncommitted changes. Commit or stash them first."
  exit 1
fi

if ! git am --3way "$PORT_DIR"/patches/*.patch; then
  echo
  echo "A patch didn't apply cleanly."
  echo "Fix the conflict and run 'git am --continue', or undo with 'git am --abort'."
  exit 1
fi

echo "Port patches applied."
