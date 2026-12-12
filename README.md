# Crimson Nocturne

A dark crimson and amber theme for an existing Arch Linux Illogical Impulse desktop running Hyprland and Quickshell.

## What it themes

- Illogical Impulse's Material palette through the existing Matugen template pipeline
- Hyprland borders and Hyprlock
- Waybar, Fuzzel, Foot, GTK 3/4, and Kvantum
- The modifier-only Super workspace-number overlay conflict

The existing Illogical Impulse shell remains in place, including app search, workspace overview, sidebars, clipboard tools, wallpaper selection, media controls, and settings. Tapping Super continues to open app search; `Super + number` continues to switch workspaces. No packages are installed or removed.

Caelestia is a design reference for a cohesive, wallpaper-aware Quickshell desktop and launcher-to-wallpaper flow. This project does not install or include Caelestia code: [Caelestia Shell](https://github.com/caelestia-dots/shell).

## Install

Back up the existing configuration first. From this directory, run:

```sh
./apply.sh /path/to/wallpaper.png
```

The script installs the theme into the matching user configuration paths, then asks the existing Matugen installation to regenerate wallpaper-derived colors. Review the file list in `apply.sh` before running it. It does not install packages, change the login manager, or replace the Illogical Impulse shell.

Restart apps that were already open when you applied the theme. Reload Hyprland if its borders or keybindings have not updated in the current session.

## Files

- `matugen/`: palette and templates consumed by the existing Matugen configuration
- `waybar/`, `foot/`, `fuzzel/`, `hyprlock/`, `gtk-*`, `Kvantum/`: application and toolkit styling
- `hypr/custom/keybinds.lua`: removes the conflicting standalone Super key handlers
- `apply.sh`: installs these files for the current user and regenerates the palette

This theme assumes the target desktop already has the relevant apps and matching Matugen template destinations. It does not contain the wallpaper image or any machine-specific backup.
