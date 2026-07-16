# Vesper for HyDE

A near-black [HyDE](https://github.com/HyDE-Project/HyDE) theme inspired by
[Omarchy Vesper](https://github.com/Zheonatan/omarchy-vesper-theme), with mint
focus states, peach highlights, coral urgency, compact window spacing, and ten
curated 4K wallpapers.

[![Validate theme](https://github.com/KitsuneKode/vesper-hyde-theme/actions/workflows/validate.yml/badge.svg)](https://github.com/KitsuneKode/vesper-hyde-theme/actions/workflows/validate.yml)

![Vesper wallpaper collection](preview.jpg)

## Install

Import the public repository with HyDE's theme utility:

```bash
hydectl theme import \
  --name Vesper \
  --url https://github.com/KitsuneKode/vesper-hyde-theme

hydectl theme set Vesper
```

If your HyDE installation uses the newer `Hyde` command:

```bash
Hyde theme import Vesper https://github.com/KitsuneKode/vesper-hyde-theme
Hyde theme set Vesper
```

> [!NOTE]
> Vesper supplies theme colors, GTK and Kvantum assets, terminal integrations,
> and wallpapers. It deliberately keeps your current icons, cursor, fonts,
> animations, Hyprlock layout, and SDDM configuration.

## Theme Highlights

- Near-black surfaces with soft-white text
- Mint active states, peach secondary accents, and coral urgency
- Compact One Dark-style Hyprland spacing
- Matching Kitty and Ghostty 16-color palettes
- Coordinated Rofi, Waybar, Wallbash, GTK, and Kvantum styling
- Ten numbered 3840×2160 wallpapers, including the original Omarchy wallpaper
  and nine original Vesper-inspired scenes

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

## Window Geometry

The window dimensions follow HyDE's One Dark theme for a tighter layout that
uses more of the screen while retaining visible separation:

```ini
border_size = 2
gaps_in = 4
gaps_out = 10
rounding = 2
```

Vesper keeps its own border colors, group states, blur settings, and
shadow-free visual direction.

## Included Integrations

| Integration | Included |
| --- | --- |
| Hyprland window and group borders | Yes |
| Kitty | Yes |
| Ghostty | Yes |
| Rofi | Yes |
| Waybar | Yes |
| Wallbash `theme.dcol` | Yes |
| GTK2, GTK3, GTK4, Cinnamon, GNOME Shell, Metacity, and XFWM | Yes |
| Kvantum | Yes |
| 4K wallpapers | 10 |

The repository does not override application-specific themes, editor themes,
icon packs, cursor themes, fonts, animation presets, or your Hyprlock layout.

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

Use HyDE's normal wallpaper selector to switch between them.

## Local Development

Clone the repository and run the complete checks:

```bash
git clone https://github.com/KitsuneKode/vesper-hyde-theme
cd vesper-hyde-theme

bash scripts/validate-theme.sh
bash scripts/simulate-install.sh
```

If [`just`](https://github.com/casey/just) is installed:

```bash
just validate
just simulate-install
just install
```

Validation checks required files, HyDE destination directives, exact window
geometry, wallpaper dimensions, portable symlinks, the complete Wallbash map,
Kitty/Ghostty palette parity, shell syntax, and the GTK archive structure. The
installation simulation uses an isolated temporary directory and does not
alter your active HyDE configuration.

## Rebuild the GTK Archive

The prebuilt archive is included. Maintainers can regenerate it from an
installed HyDE Wallbash GTK theme:

```bash
WALLBASH_GTK_SOURCE="$HOME/.local/share/themes/Wallbash-Gtk" \
  bash scripts/build-gtk-arc.sh
```

The output is deterministic and contains a single top-level `Vesper-Gtk/`
directory.

## HyDE Gallery

Vesper has been submitted to the
[official HyDE Gallery](https://hydeproject.pages.dev/en/theming/gallery/) in
[HyDE-Project/hyde-gallery#116](https://github.com/HyDE-Project/hyde-gallery/pull/116).

## Credits

See [ATTRIBUTION.md](ATTRIBUTION.md) for the Omarchy wallpaper, HyDE GTK,
Kvantum, and generated-wallpaper credits.

This repository uses GPL-3.0 because `Vesper-Gtk` is derived from HyDE's
GPL-3.0 `Wallbash-Gtk`. The original Omarchy wallpaper is separately credited
and is not claimed to be relicensed.
