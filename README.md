# linux-recycle-bin
A windows style terminal recycle bin so that you don't delete all your files with rm -rf.

A lightweight, dependency-free CLI Recycle Bin for Bash that intercepts rm, logs original file paths, lets you restore deleted files anytime, and dynamically updates your ~/RecycleBin folder icon across desktop environments.

---

## Features

- Safe rm Override: Moves deleted files, folders, and symlinks to ~/RecycleBin with nanosecond timestamps to prevent filename collisions.
- Smart Restoration (restore): Restore individual files back to their exact original paths—or bring everything back at once with restore --all.
- Safe Cleanup (emptybin): Permanently wipes the Recycle Bin only after explicit confirmation.
- Cross-Desktop Dynamic Icons: Automatically swaps ~/RecycleBin between empty and full icons on KDE Plasma (.directory) and GNOME / XFCE / Cinnamon / MATE (gio).

---

## Requirements

- Bash (pre-installed on virtually all Linux distributions)
- Desktop Icon Support (optional):
  - KDE Plasma: Works out of the box via .directory folder metadata.
  - GNOME / XFCE / Cinnamon / MATE: You must have gio installed (glib2) to use the dynamic folder icon feature to its full extent. Without gio, all CLI commands (rm, restore, emptybin) will still work normally.

---

## Installation

1. Clone the repository:
   ```git clone https://github.com/Samik-Hasan67/linux-recycle-bin ~/linux-recycle-bin```

2. Run the installer script:
   ```bash ~/linux-recycle-bin/install.sh```

3. Reload your terminal configuration:
   ```source ~/.bashrc```

---

## Uninstallation

1. Run the uninstaller script:
   ```bash ~/linux-recycle-bin/uninstall.sh```

2. Restore the default rm command in your current terminal (or simply open a new terminal):
   ```unset -f rm restore update_bin_icon emptybin```

3. Remove the cloned repository folder (optional):
   ```rm -rf ~/linux-recycle-bin```

---

## Usage

### Move files to the Recycle Bin
Use rm just like you normally do:
rm file.txt
rm -rf my_folder/

### List deleted files
Run restore with no arguments to see everything currently in the bin:
restore

### Restore a specific file
Pass the original filename (if multiple versions exist, the most recently deleted one is restored):
restore file.txt

### Restore everything at once
restore --all
or
restore -a

### Permanently empty the Recycle Bin
emptybin

### Bypass the Recycle Bin (Permanent Delete)
If you ever need to permanently delete a file immediately without sending it to ~/RecycleBin, prefix rm with command:
command rm -rf file.txt

## Pinning the Recycle Bin to Your Desktop (Recommended)

To actually see the dynamic empty/full Windows Recycle Bin icon update in real time, pin `~/RecycleBin` to your Desktop or File Manager sidebar:

### Option 1: Create a Desktop Shortcut (All Desktop Environments)
Create a `.desktop` file so it appears right on your Desktop:

```bash
cat << 'EOF' > ~/Desktop/RecycleBin.desktop
[Desktop Entry]
Type=Application
Name=Recycle Bin
Icon=user-trash
Exec=xdg-open \$HOME/RecycleBin
EOF
chmod +x ~/Desktop/RecycleBin.desktop
```
and also run
```ln -s ~/RecycleBin ~/Desktop/RecycleBin```

*(Tip: On GNOME or Cinnamon, right-click the file on your Desktop and select **"Allow Launching"**).*

### Option 2: Pin to Your File Manager Sidebar
Open your file manager (Dolphin, Nautilus/Files, Thunar, or Nemo) and drag **`~/RecycleBin`** into the left **Places / Bookmarks** sidebar for one-click access.
---

## Notes

- KDE Plasma / Dolphin: Dolphin may occasionally require pressing F5 to refresh the folder view after an icon change.
- SSH / Root Shells: Because this overrides rm in your user's ~/.bashrc, remember that remote servers or sudo subshells will still use the standard permanent rm.
