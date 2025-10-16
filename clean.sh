#!/bin/bash
# List largest folders in home directory

# Require sudo for full visibility inside ~/Library
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root: sudo $0"
  exit 1
fi

echo "Scanning $HOME ..."

# Show top 30 biggest subfolders two levels deep
du -xh -d 2 "$HOME" 2>/dev/null | sort -hr | head -n 30
