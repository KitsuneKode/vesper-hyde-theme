#!/usr/bin/env bash
set -Eeuo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
theme_source="$repo_root/Configs/.config/hyde/themes/Vesper"
gtk_archive="$repo_root/Source/arcs/Gtk_Vesper-Gtk.tar.gz"
temp_root="$(mktemp -d)"
temp_home="$temp_root/home"

cleanup() {
    rm -rf -- "$temp_root"
}
trap cleanup EXIT

mkdir -p \
    "$temp_home/.config/hyde/themes/Vesper" \
    "$temp_home/.local/share/themes"

cp -a "$theme_source/." "$temp_home/.config/hyde/themes/Vesper/"
tar -xzf "$gtk_archive" -C "$temp_home/.local/share/themes"

test -f "$temp_home/.config/hyde/themes/Vesper/hypr.theme"
test -L "$temp_home/.config/hyde/themes/Vesper/wall.set"
test -L "$temp_home/.config/hyde/themes/Vesper/wall.hyprlock.png"
test -f "$temp_home/.local/share/themes/Vesper-Gtk/index.theme"

desktop_wall="$(readlink "$temp_home/.config/hyde/themes/Vesper/wall.set")"
lock_wall="$(readlink "$temp_home/.config/hyde/themes/Vesper/wall.hyprlock.png")"

test -f "$temp_home/.config/hyde/themes/Vesper/$desktop_wall"
test -f "$temp_home/.config/hyde/themes/Vesper/$lock_wall"
# shellcheck disable=SC2016
grep -Eq '^[[:space:]]*\$GTK_THEME[[:space:]]*=[[:space:]]*Vesper-Gtk[[:space:]]*$' \
    "$temp_home/.config/hyde/themes/Vesper/hypr.theme"

printf 'PASS: temporary installation simulation\n'
