#!/usr/bin/env bash
set -Eeuo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
source_theme="${WALLBASH_GTK_SOURCE:-/home/kitsunekode/.local/share/themes/Wallbash-Gtk}"
archive_dir="$repo_root/Source/arcs"
archive_path="$archive_dir/Gtk_Vesper-Gtk.tar.gz"
gtk4_dir="$repo_root/Configs/.config/hyde/themes/Vesper/gtk-4.0"
temp_root="$(mktemp -d)"
staged_theme="$temp_root/Vesper-Gtk"

cleanup() {
    rm -rf -- "$temp_root"
}
trap cleanup EXIT

[[ -d "$source_theme" ]] || {
    printf 'Wallbash GTK source not found: %s\n' "$source_theme" >&2
    exit 1
}

cp -a -- "$source_theme" "$staged_theme"

while IFS= read -r -d '' text_file; do
    sed -i \
        -e 's/#1D2021/#101010/g' \
        -e 's/#1d2021/#101010/g' \
        -e 's/#1D1D1D/#101010/g' \
        -e 's/#1d1d1d/#101010/g' \
        -e 's/#1A1A1A/#161616/g' \
        -e 's/#1a1a1a/#161616/g' \
        -e 's/#FCFCFC/#D4D4D4/g' \
        -e 's/#fcfcfc/#d4d4d4/g' \
        -e 's/#D6D6D6/#99FFE4/g' \
        -e 's/#d6d6d6/#99ffe4/g' \
        -e 's/#F28B82/#FF8080/g' \
        -e 's/#f28b82/#ff8080/g' \
        -e 's/#81C995/#99FFE4/g' \
        -e 's/#81c995/#99ffe4/g' \
        -e 's/#FDD633/#FFC799/g' \
        -e 's/#fdd633/#ffc799/g' \
        -e 's/#c7c7c7/#B8FFF0/g' \
        -e 's/#999999/#A0A0A0/g' \
        -e 's/rgba(252,252,252/rgba(212,212,212/g' \
        -e 's/rgba(242, 205, 205/rgba(255, 199, 153/g' \
        -e 's/Wallbash-Gtk/Vesper-Gtk/g' \
        "$text_file"
done < <(grep -IlrZ '' "$staged_theme")

if [[ -f "$staged_theme/index.theme" ]]; then
    sed -i \
        -e 's/^Name=.*/Name=Vesper-Gtk/' \
        -e 's/^GtkTheme=.*/GtkTheme=Vesper-Gtk/' \
        "$staged_theme/index.theme"
fi

mkdir -p "$archive_dir" "$gtk4_dir"
cp -a -- "$staged_theme/gtk-4.0/gtk.css" "$gtk4_dir/gtk.css"
cp -a -- "$staged_theme/gtk-4.0/gtk-dark.css" "$gtk4_dir/gtk-dark.css"

tar \
    --sort=name \
    --mtime='UTC 1970-01-01' \
    --owner=0 \
    --group=0 \
    --numeric-owner \
    -czf "$archive_path" \
    -C "$temp_root" \
    Vesper-Gtk

printf 'Built %s\n' "${archive_path#"$repo_root/"}"
