#!/bin/bash
# macOS disk usage scanner (home dir only, excludes iCloud)

# Require sudo
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root: sudo $0"
  exit 1
fi

TARGET="$HOME"
EXCLUDE="$HOME/Library/Mobile Documents"

echo "Scanning $TARGET (excluding iCloud)..."

du -xh -d 2 "$TARGET" --exclude "$EXCLUDE" 2>/dev/null | sort -hr | head -n 30
