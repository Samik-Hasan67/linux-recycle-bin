#!/usr/bin/env bash

set -e

USER_BASHRC="$HOME/.bashrc"
ICON_DIR="$HOME/.local/share/icons"

echo "Uninstalling linux-recycle-bin..."

# 1. Remove the linux-recycle-bin block from ~/.bashrc
if grep -Fq "# >>> linux-recycle-bin >>>" "$USER_BASHRC" 2>/dev/null; then
    sed -i '/# >>> linux-recycle-bin >>>/,/# <<< linux-recycle-bin <<</d' "$USER_BASHRC"
    echo "Removed linux-recycle-bin functions from ~/.bashrc"
else
    echo "No linux-recycle-bin block found in ~/.bashrc"
fi

# 2. Remove custom icons
command rm -f "$ICON_DIR/empty-bin.png" "$ICON_DIR/full-bin.png"
echo "Removed custom icons from $ICON_DIR"

# 3. Safely remove ~/RecycleBin only if no deleted files remain inside
if [ -d "$HOME/RecycleBin" ]; then
    if [ -n "$(ls -A "$HOME/RecycleBin" 2>/dev/null | grep -Ev '^(\.history\.log|\.directory)$')" ]; then
        echo "Warning: ~/RecycleBin still contains deleted files! Keeping ~/RecycleBin so you don't lose data."
    else
        command rm -rf "$HOME/RecycleBin"
        echo "Removed empty ~/RecycleBin folder"
    fi
fi

echo "Uninstall complete! Run 'unset -f rm restore update_bin_icon emptybin' or open a new terminal."
