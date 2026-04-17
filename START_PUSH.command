#!/bin/bash

# This is a macOS .command file that can be double-clicked
# It will open Terminal and run the push script

cd "$(dirname "$0")"
./PUSH_NOW.sh

echo ""
echo "Press any key to close this window..."
read -n 1
