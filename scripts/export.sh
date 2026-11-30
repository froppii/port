#!/bin/bash
# Rewrites patches/ from your commits on the Chromium "port" branch.
# Run this after committing a change in Chromium. Every commit since
# CHROMIUM_COMMIT becomes one numbered patch.
#
# Usage: scripts/export.sh
# Set CHROMIUM_DIR to use a folder other than ~/chromium.
set -euo pipefail

PORT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CHROMIUM_DIR="${CHROMIUM_DIR:-$HOME/chromium}"
COMMIT="$(cat "$PORT_DIR/CHROMIUM_COMMIT")"

cd "$CHROMIUM_DIR/src"

rm -f "$PORT_DIR"/patches/*.patch
git format-patch "$COMMIT..port" -o "$PORT_DIR/patches"

echo
echo "Patches updated. Review with 'git status' in $PORT_DIR, then commit."
