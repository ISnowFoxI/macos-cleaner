#!/bin/bash
# List largest folders on macOS

# Require sudo/root
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root: sudo $0"
  exit 1
fi

echo "Scanning... this may take a while."

# Change depth as needed
du -xh -d 2 / 2>/dev/null | sort -hr | head -n 30
