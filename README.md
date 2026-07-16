# Vesper for HyDE

An installable HyDE port of the Omarchy Vesper theme: near-black surfaces,
soft white text, mint focus states, peach highlights, coral urgency, square
corners, and a curated set of ten 4K wallpapers.

![Vesper wallpaper collection](preview.jpg)

## Included

- Hyprland window and group borders
- Kitty terminal theme
- Ghostty terminal theme
- Rofi launcher colors
- Waybar colors
- Wallbash `theme.dcol`
- Vesper-colored GTK2, GTK3, GTK4, Cinnamon, GNOME Shell, Metacity, and XFWM
- Complete Kvantum theme
- Separate desktop and Hyprlock wallpaper defaults
- Ten numbered 3840×2160 wallpapers
- Structural validation and a non-mutating installation simulation

The theme deliberately leaves your existing icon, cursor, font, animation, and
Hyprlock layout choices alone.

## Palette

| Role | Color |
| --- | --- |
| Background | `#101010` |
| Raised surface | `#161616` |
| Selection | `#232323` |
| Border | `#343434` |
| Text | `#D4D4D4` |
| Mint | `#99FFE4` |
| Peach | `#FFC799` |
| Coral | `#FF8080` |

## Install

Clone or open this repository, then run:

```bash
cd /home/kitsunekode/Projects/themes/vesper-hyde-theme
bash scripts/validate-theme.sh
hydectl theme import --name Vesper --url "$PWD"
```

If [`just`](https://github.com/casey/just) is installed:

```bash
just validate
just install
```

The installer follows HyDE's current fallback order:

1. `Hyde theme import`
2. `hydectl theme import`
3. legacy `themepatcher.sh`

After import, select `Vesper` from HyDE's theme selector.

## Validate Without Installing

These commands do not alter your active HyDE configuration:

```bash
bash scripts/validate-theme.sh
bash scripts/simulate-install.sh
```

Validation checks required files, destination directives, wallpaper dimensions,
portable symlinks, the complete Wallbash map, Kitty/Ghostty palette parity, and
the mandatory GTK archive structure.

## Wallpapers

The numeric prefixes keep the collection in a deliberate order:

1. Original Omarchy Vesper
2. Mint Platform — default desktop wallpaper
3. Peach Rooftop
4. Rain Coral Street
5. Mint Megacity
6. Coral Night Market
7. Luminous Planes
8. Vesper Orbits — default lock-screen wallpaper
9. Twilight Ridge
10. Vesper Signal

Use your normal HyDE wallpaper selector to switch between them.

## Rebuild the GTK Archive

The prebuilt archive is included. Maintainers can regenerate it from an
installed HyDE Wallbash GTK theme:

```bash
WALLBASH_GTK_SOURCE="$HOME/.local/share/themes/Wallbash-Gtk" \
    bash scripts/build-gtk-arc.sh
```

The output is deterministic and must contain a single top-level
`Vesper-Gtk/` directory.

## Credits and License

See [ATTRIBUTION.md](ATTRIBUTION.md) for the Omarchy wallpaper, HyDE GTK,
Kvantum, and generated-wallpaper credits.

The repository is GPL-3.0 because `Vesper-Gtk` is derived from HyDE's
GPL-3.0 `Wallbash-Gtk`. The original Omarchy wallpaper is separately credited
and is not claimed to be relicensed.

