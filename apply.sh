#!/bin/sh
set -eu

if [ "$#" -ne 1 ] || [ ! -f "$1" ]; then
    echo "Usage: $0 /path/to/wallpaper-image" >&2
    exit 2
fi

src=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cfg="$HOME/.config"

install -D -m 0644 "$src/matugen/colors.json" "$cfg/matugen/templates/colors.json"
install -D -m 0644 "$src/matugen/hyprland/colors.lua" "$cfg/matugen/templates/hyprland/colors.lua"
install -D -m 0644 "$src/matugen/hyprland/hyprlock-colors.conf" "$cfg/matugen/templates/hyprland/hyprlock-colors.conf"
install -D -m 0644 "$src/matugen/fuzzel/fuzzel_theme.ini" "$cfg/matugen/templates/fuzzel/fuzzel_theme.ini"
install -D -m 0644 "$src/matugen/gtk-3.0/gtk.css" "$cfg/matugen/templates/gtk-3.0/gtk.css"
install -D -m 0644 "$src/matugen/gtk-4.0/gtk.css" "$cfg/matugen/templates/gtk-4.0/gtk.css"

install -D -m 0644 "$src/waybar/theme.css" "$cfg/waybar/theme.css"
install -D -m 0644 "$src/foot/foot.ini" "$cfg/foot/foot.ini"
install -D -m 0644 "$src/fuzzel/fuzzel.ini" "$cfg/fuzzel/fuzzel.ini"
install -D -m 0644 "$src/hyprlock/hyprlock.conf" "$cfg/hypr/hyprlock.conf"
install -D -m 0644 "$src/gtk-3.0/settings.ini" "$cfg/gtk-3.0/settings.ini"
install -D -m 0644 "$src/gtk-4.0/settings.ini" "$cfg/gtk-4.0/settings.ini"
install -D -m 0644 "$src/Kvantum/MaterialAdw/MaterialAdw.kvconfig" "$cfg/Kvantum/MaterialAdw/MaterialAdw.kvconfig"
install -D -m 0644 "$src/hypr/custom/keybinds.lua" "$cfg/hypr/custom/keybinds.lua"

matugen image "$1" --mode dark --type scheme-vibrant --source-color-index 0
printf 'Crimson Nocturne installed. Restart affected apps or reload Hyprland if needed.\n'
