#!/bin/bash
# This script organizes files based on their extensions

for file in *; do
  if [ -f "$file" ] && [ "$file" != "organize.sh" ]; then
    ext="${file##*.}"
    mkdir -p "$ext"
    mv "$file" "$ext"/
  fi
done

echo "✅ Files have been organized successfully!"
