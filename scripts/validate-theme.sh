#!/usr/bin/env bash
set -Eeuo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
theme_root="$repo_root/Configs/.config/hyde/themes/Vesper"
wallpaper_root="$theme_root/wallpapers"
archive="$repo_root/Source/arcs/Gtk_Vesper-Gtk.tar.gz"

fail() {
    printf 'FAIL: %s\n' "$*" >&2
    exit 1
}

pass() {
    printf 'PASS: %s\n' "$*"
}

require_command() {
    command -v "$1" >/dev/null 2>&1 || fail "required command not found: $1"
}

assert_first_line() {
    local file="$1"
    local expected="$2"
    local actual

    IFS= read -r actual < "$file"
    [[ "$actual" == "$expected" ]] ||
        fail "incorrect destination directive in ${file#"$repo_root/"}"
}

assert_hypr_value() {
    local key="$1"
    local expected="$2"
    local file="$theme_root/hypr.theme"

    grep -Eq "^[[:space:]]*${key}[[:space:]]*=[[:space:]]*${expected}[[:space:]]*$" "$file" ||
        fail "hypr.theme must set ${key} = ${expected}"
}

assert_relative_wall_link() {
    local link_path="$1"
    local link_name="${link_path##*/}"
    local target
    local resolved

    [[ -L "$link_path" ]] || fail "missing wallpaper symlink: $link_name"
    target="$(readlink "$link_path")"
    [[ "$target" != /* ]] || fail "$link_name must use a relative target"
    resolved="$(realpath -m -- "$(dirname -- "$link_path")/$target")"
    [[ "$resolved" == "$wallpaper_root/"* ]] ||
        fail "$link_name must resolve inside wallpapers/"
    [[ -f "$resolved" ]] || fail "$link_name points to a missing wallpaper"
}

for command_name in bash file grep identify readlink realpath sed sort tar; do
    require_command "$command_name"
done

[[ -f "$repo_root/README.md" ]] || fail "missing README.md"
[[ -f "$repo_root/.github/workflows/validate.yml" ]] ||
    fail "missing GitHub validation workflow"

grep -Fq 'https://github.com/KitsuneKode/vesper-hyde-theme' "$repo_root/README.md" ||
    fail "README must include the public repository URL"
grep -Fq 'gaps_in = 4' "$repo_root/README.md" ||
    fail "README must document Vesper geometry"
grep -Fq 'bash scripts/validate-theme.sh' "$repo_root/.github/workflows/validate.yml" ||
    fail "workflow must run theme validation"
pass "repository documentation and CI contract"

[[ -d "$theme_root" ]] || fail "missing theme directory"

required_files=(
    "hypr.theme"
    "kitty.theme"
    "ghostty.theme"
    "rofi.theme"
    "waybar.theme"
    "theme.dcol"
    "kvantum/kvantum.theme"
    "kvantum/kvconfig.theme"
    "gtk-4.0/gtk.css"
    "gtk-4.0/gtk-dark.css"
)

for relative_path in "${required_files[@]}"; do
    [[ -f "$theme_root/$relative_path" ]] ||
        fail "missing required file: Configs/.config/hyde/themes/Vesper/$relative_path"
done
pass "required theme files"

# These are intentionally literal HyDE destination directives.
# shellcheck disable=SC2016
assert_first_line \
    "$theme_root/hypr.theme" \
    '$HOME/.config/hypr/themes/theme.conf|> $HOME/.config/hypr/themes/colors.conf'
# shellcheck disable=SC2016
assert_first_line \
    "$theme_root/kitty.theme" \
    '$HOME/.config/kitty/theme.conf|killall -SIGUSR1 kitty'
# shellcheck disable=SC2016
assert_first_line \
    "$theme_root/ghostty.theme" \
    '$HOME/.config/ghostty/themes/hyde-active'
# shellcheck disable=SC2016
assert_first_line \
    "$theme_root/rofi.theme" \
    '$HOME/.config/rofi/theme.rasi'
# shellcheck disable=SC2016
assert_first_line \
    "$theme_root/waybar.theme" \
    '$HOME/.config/waybar/theme.css|${scrDir}/wbarconfgen.sh'
# shellcheck disable=SC2016
assert_first_line \
    "$theme_root/kvantum/kvantum.theme" \
    '$HOME/.config/Kvantum/wallbash/wallbash.svg'
# shellcheck disable=SC2016
assert_first_line \
    "$theme_root/kvantum/kvconfig.theme" \
    '$HOME/.config/Kvantum/wallbash/wallbash.kvconfig'
pass "theme destination directives"

assert_hypr_value "border_size" "2"
assert_hypr_value "gaps_in" "4"
assert_hypr_value "gaps_out" "10"
assert_hypr_value "rounding" "2"
pass "One Dark window geometry"

mapfile -d '' wallpapers < <(
    find "$wallpaper_root" -maxdepth 1 -type f \
        \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) \
        -print0 | sort -z
)
[[ "${#wallpapers[@]}" -eq 10 ]] ||
    fail "expected 10 wallpapers, found ${#wallpapers[@]}"

for wallpaper in "${wallpapers[@]}"; do
    dimensions="$(identify -ping -format '%w %h' "$wallpaper" 2>/dev/null)" ||
        fail "unreadable wallpaper: ${wallpaper##*/}"
    read -r width height <<< "$dimensions"
    (( width >= 1920 && height >= 1080 )) ||
        fail "wallpaper below 1920x1080: ${wallpaper##*/} (${width}x${height})"
done
pass "10 readable wallpapers at 1920x1080 or larger"

assert_relative_wall_link "$theme_root/wall.set"
assert_relative_wall_link "$theme_root/wall.hyprlock.png"
pass "portable desktop and lock-screen wallpaper links"

canonical_colors=(
    "101010"
    "161616"
    "232323"
    "343434"
    "3e3e3e"
    "d4d4d4"
    "ffffff"
    "a0a0a0"
    "99ffe4"
    "b8fff0"
    "ffc799"
    "ffcfa8"
    "ff8080"
    "ff9a9a"
)

adapter_files=(
    "$theme_root/hypr.theme"
    "$theme_root/kitty.theme"
    "$theme_root/ghostty.theme"
    "$theme_root/rofi.theme"
    "$theme_root/waybar.theme"
    "$theme_root/theme.dcol"
    "$theme_root/kvantum/kvconfig.theme"
    "$theme_root/gtk-4.0/gtk-dark.css"
)

for color in "${canonical_colors[@]}"; do
    grep -Eqi "#?${color}" "${adapter_files[@]}" ||
        fail "canonical color missing from adapters: #${color^^}"
done
pass "canonical Vesper palette"

mapfile -t kitty_palette < <(
    sed -n -E 's/^[[:space:]]*color([0-9]|1[0-5])[[:space:]]+#[[:space:]]*([0-9A-Fa-f]{6}).*/\2/p' \
        "$theme_root/kitty.theme"
)
mapfile -t ghostty_palette < <(
    sed -n -E 's/^[[:space:]]*palette[[:space:]]*=[[:space:]]*([0-9]|1[0-5])=#([0-9A-Fa-f]{6}).*/\2/p' \
        "$theme_root/ghostty.theme"
)

[[ "${#kitty_palette[@]}" -eq 16 ]] ||
    fail "Kitty must define exactly 16 ANSI colors"
[[ "${#ghostty_palette[@]}" -eq 16 ]] ||
    fail "Ghostty must define exactly 16 ANSI colors"

for index in "${!kitty_palette[@]}"; do
    [[ "${kitty_palette[index],,}" == "${ghostty_palette[index],,}" ]] ||
        fail "Kitty/Ghostty ANSI mismatch at color $index"
done
pass "matching Kitty and Ghostty ANSI palettes"

grep -qx 'dcol_mode="dark"' "$theme_root/theme.dcol" ||
    fail 'theme.dcol must set dcol_mode="dark"'
dcol_count="$(grep -Ec '^dcol_' "$theme_root/theme.dcol")"
[[ "$dcol_count" -eq 89 ]] ||
    fail "theme.dcol must define 89 dcol assignments, found $dcol_count"
pass "complete Wallbash color map"

[[ -f "$archive" ]] || fail "missing GTK archive: Source/arcs/Gtk_Vesper-Gtk.tar.gz"
tar -tzf "$archive" >/dev/null || fail "GTK archive cannot be listed"
mapfile -t archive_roots < <(tar -tzf "$archive" | sed '/^$/d; s#/.*##' | sort -u)
[[ "${#archive_roots[@]}" -eq 1 && "${archive_roots[0]}" == "Vesper-Gtk" ]] ||
    fail "GTK archive top-level directory must be Vesper-Gtk"
pass "GTK archive structure"

while IFS= read -r -d '' script; do
    bash -n "$script" || fail "shell syntax error: ${script#"$repo_root/"}"
done < <(find "$repo_root/scripts" -maxdepth 1 -type f -name '*.sh' -print0)
pass "shell syntax"

printf '\nVesper theme validation completed successfully.\n'
