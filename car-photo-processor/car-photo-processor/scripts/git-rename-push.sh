#!/bin/bash

# Usage: ./git-rename-push.sh <old_file> <new_file>

OLD_FILE=$1
NEW_FILE=$2

if [ -z "$OLD_FILE" ] || [ -z "$NEW_FILE" ]; then
    echo "Error: Missing arguments."
    echo "Usage: $0 <old_file> <new_file>"
    exit 1
fi

if [ ! -f "$OLD_FILE" ]; then
    echo "Error: File '$OLD_FILE' not found."
    exit 1
fi

# Rename the file
mv "$OLD_FILE" "$NEW_FILE"

# Stage, commit, and push
git add .
git commit -m "Rename $OLD_FILE to $NEW_FILE"
git push origin main

echo "Successfully renamed, committed, and pushed: $OLD_FILE -> $NEW_FILE"
