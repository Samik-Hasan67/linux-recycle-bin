#!/usr/bin/env bash

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ICON_DIR="$HOME/.local/share/icons"
REPO_BASHRC="$REPO_DIR/RecycleBin"
USER_BASHRC="$HOME/.bashrc"

echo "Installing linux-recycle-bin..."

# 1. Create required directories
mkdir -p "$HOME/RecycleBin" "$ICON_DIR"

# 2. Install the empty and full bin icons
if [ -f "$REPO_DIR/empty-bin.png" ] && [ -f "$REPO_DIR/full-bin.png" ]; then
    cp "$REPO_DIR/empty-bin.png" "$ICON_DIR/empty-bin.png"
    cp "$REPO_DIR/full-bin.png" "$ICON_DIR/full-bin.png"
    echo "Installed empty-bin.png and full-bin.png to $ICON_DIR"
else
    echo "Error: empty-bin.png or full-bin.png not found in $REPO_DIR"
    exit 1
fi

# 3. Append the recycle bin functions to ~/.bashrc if not already added
if [ ! -f "$REPO_BASHRC" ]; then
    echo "Error: .bashrc not found in $REPO_DIR"
    exit 1
fi

if ! grep -Fq "# >>> linux-recycle-bin >>>" "$USER_BASHRC" 2>/dev/null; then
    {
        printf "\n# >>> linux-recycle-bin >>>\n"
        cat "$REPO_BASHRC"
        printf "\n# <<< linux-recycle-bin <<<\n"
    } >> "$USER_BASHRC"
    echo "Added linux-recycle-bin functions to ~/.bashrc"
else
    echo "Already installed in ~/.bashrc"
fi

# 4. Apply the initial empty folder icon right away
source "$REPO_BASHRC"
update_bin_icon

echo "Installation complete! Run 'source ~/.bashrc' or open a new terminal to start using it."
