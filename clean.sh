#!/bin/bash
# List largest folders on macOS with proper permissions

echo "Scanning... this may take a while."

# Change depth if you want more/less granularity
sudo du -xh -d 2 / 2>/dev/null | sort -hr | head -n 30
