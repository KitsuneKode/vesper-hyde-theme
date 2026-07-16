# Vesper HyDE Theme Design

## Goal

Create a complete, installable HyDE theme named `Vesper` by faithfully porting
the Omarchy Vesper color system and interaction styling, then extending it with
a cohesive ten-wallpaper collection.

The result must work as a standalone HyDE theme repository. It must not require
the Omarchy theme to be installed.

## Sources of Truth

- HyDE theme layout and installation contract:
  <https://hydeproject.pages.dev/en/theming/making-themes/>
- HyDE starter repository:
  <https://github.com/richen604/hyde-theme-starter>
- Original Omarchy Vesper theme:
  <https://github.com/Zheonatan/omarchy-vesper-theme>
- Primary local compatibility reference:
  `/home/kitsunekode/.config/hyde/themes/Ever Blushing`
- Installed local comparison set:
  `/home/kitsunekode/.config/hyde/themes`

The original Omarchy theme controls the palette and visual character. Current
HyDE documentation, the installed HyDE importer, and starter conventions
control package structure and installation behavior. Local installed themes
are used to identify integrations that are current in the user's environment
but under-documented by the public starter.

## Theme Identity

The package and installed theme name is `Vesper`.

Vesper is a dark, restrained developer theme built from near-black surfaces,
soft neutral text, mint highlights, warm peach accents, and sparing coral
warnings. It uses square corners, crisp borders, and generous negative space.

### Canonical Palette

| Role | Color |
| --- | --- |
| Primary background | `#101010` |
| Raised background | `#161616` |
| Selection background | `#232323` |
| Border | `#343434` |
| Active border | `#3E3E3E` |
| Primary foreground | `#D4D4D4` |
| Bright foreground | `#FFFFFF` |
| Muted foreground | `#A0A0A0` |
| Mint | `#99FFE4` |
| Bright mint | `#B8FFF0` |
| Peach | `#FFC799` |
| Soft peach | `#FFCFA8` |
| Coral | `#FF8080` |
| Bright coral | `#FF9A9A` |

The ANSI terminal ordering will match the original Omarchy Vesper Alacritty
and Kitty definitions exactly.

## Repository Structure

The repository will follow the current HyDE starter convention:

```text
.
├── Configs/
│   └── .config/
│       └── hyde/
│           └── themes/
│               └── Vesper/
│                   ├── gtk-4.0/
│                   │   ├── gtk.css
│                   │   └── gtk-dark.css
│                   ├── kvantum/
│                   │   ├── kvantum.theme
│                   │   └── kvconfig.theme
│                   ├── wallpapers/
│                   │   └── ten wallpaper image files
│                   ├── ghostty.theme
│                   ├── hypr.theme
│                   ├── kitty.theme
│                   ├── rofi.theme
│                   ├── theme.dcol
│                   ├── wall.hyprlock.png
│                   ├── wall.set
│                   └── waybar.theme
├── Source/
│   └── arcs/
│       └── Gtk_Vesper-Gtk.tar.gz
├── docs/
│   └── superpowers/
│       └── specs/
├── scripts/
│   └── validate-theme.sh
├── .gitignore
├── ATTRIBUTION.md
├── LICENSE
├── README.md
└── justfile
```

`wall.set` will be a relative symbolic link to the default wallpaper so it
remains valid after cloning or importing the repository elsewhere.
`wall.hyprlock.png` will be a second relative symbolic link to a quieter
wallpaper selected specifically for lock-screen legibility.

## HyDE Configuration

### Hyprland

`hypr.theme` will:

- begin with HyDE's required destination directive;
- select the bundled `Vesper-Gtk` GTK theme;
- retain HyDE's default icon and cursor themes unless a compatible archive is
  explicitly bundled;
- set dark color-scheme preference;
- reproduce the Omarchy Vesper layout values:
  - 2 px borders;
  - 5 px inner gaps;
  - 20 px outer gaps;
  - zero corner rounding;
  - `#3E3E3E` active borders;
  - `#161616` inactive borders.
- define matching active, inactive, locked-active, and locked-inactive group
  borders, following the more complete local theme pattern.

The port will not add animations, window rules, keybindings, monitor settings,
or other behavior unrelated to appearance.

### Kitty

`kitty.theme` will begin with the required destination and reload command. Its
colors will match the original Omarchy Vesper Kitty configuration, including
normal and bright ANSI colors, selection colors, cursor colors, and foreground
and background colors.

### Ghostty

`ghostty.theme` will begin with the destination used by every locally installed
theme: `$HOME/.config/ghostty/themes/hyde-active`. It will mirror the exact
Kitty palette, cursor colors, selection colors, and sixteen ANSI colors.

### Waybar

`waybar.theme` will begin with HyDE's Waybar destination and regeneration
command. It will expose Vesper colors as CSS variables and style existing HyDE
Waybar modules without replacing the user's Waybar layout.

Mint is used for active and positive states, peach for focused or highlighted
states, coral for urgent or destructive states, gray for inactive states, and
near-black for surfaces.

### Rofi

`rofi.theme` will begin with the required destination directive and provide a
square, high-contrast launcher theme using the canonical palette. It will not
replace the user's Rofi modes or launcher behavior.

### Wallbash

`theme.dcol` will provide a deliberate fixed Vesper mapping for HyDE theme mode.
The four primary groups will cover:

1. charcoal and neutral surfaces;
2. mint accents;
3. peach accents;
4. coral alerts.

All text colors must preserve readable contrast on their associated primary
colors.

### GTK and Kvantum

The theme will use the installed official HyDE `Wallbash-Gtk` theme as its
structural source, recolor its GTK2, GTK3, GTK4, Cinnamon, GNOME Shell,
Metacity, and XFWM assets to the canonical palette, rename its top-level theme
directory to `Vesper-Gtk`, and package it as `Gtk_Vesper-Gtk.tar.gz`. This
ensures the mandatory archive is genuinely Vesper-colored rather than merely
present for importer validation. GTK4 and Kvantum theme files will be
Vesper-colored static outputs suitable for HyDE theme mode.

Icon and cursor archives will not be duplicated. HyDE's normal defaults will
be selected so the theme remains smaller and avoids unnecessary third-party
asset licensing.

The Kvantum configuration will include a complete `[GeneralColors]` mapping and
state colors rather than only a minimal accent override, following the strongest
local theme packages.

### Local Compatibility Decisions

The local theme audit adds:

- `ghostty.theme`, because it exists in every installed theme;
- `wall.hyprlock.png`, because current themes commonly separate desktop and
  lock-screen wallpaper choices;
- complete Hyprland group border states;
- complete Kvantum general and interaction colors.

It deliberately does not add:

- `animations.theme`, because only a small minority of installed themes own
  animation behavior;
- `hyprlock.theme`, because the local examples pull external fonts and replace
  the user's lock-screen layout;
- `.sort`, because it is gallery ordering metadata rather than an installation
  requirement.

## Wallpaper Collection

The package will contain exactly ten landscape wallpapers.

### Included Categories

1. The original Omarchy Vesper wallpaper, preserved without modification.
2. Three original anime-inspired wallpapers:
   - a solitary figure at a mint-lit train platform;
   - a quiet rooftop scene at peach dusk;
   - a rain-lit city street with an original character silhouette.
3. Two nocturnal cyber-city wallpapers:
   - architectural mint light against charcoal towers;
   - a minimal late-night street with coral signage.
4. Two abstract wallpapers:
   - geometric mint and peach light planes;
   - soft luminous arcs on a near-black field.
5. One atmospheric twilight landscape with warm horizon light.
6. One Vesper signature wallpaper using restrained geometric forms.

Generated anime imagery must use original, non-franchise characters. It must
not imitate a named living artist, reproduce copyrighted characters, or contain
logos from unrelated products.

### Wallpaper Constraints

- Native landscape composition, targeting 3840×2160 where generation permits.
- Minimum accepted size: 1920×1080.
- Dark visual weight suitable for desktop icons, launchers, and Waybar.
- No embedded text except the optional abstract Vesper signature treatment.
- No watermarks.
- Consistent use of the canonical Vesper palette.
- File names use lowercase ASCII kebab case.
- The default `wall.set` target will be a calm image with low center-screen
  detail and sufficient edge contrast for desktop chrome.

The original Omarchy wallpaper will be credited to its source repository in
`ATTRIBUTION.md`. It will not be presented as newly generated or relicensed.
Generated assets will be identified separately.

## Installation and Developer Commands

The `justfile` will retain the starter's compatible import fallback order:

1. `Hyde theme import`
2. `hydectl theme import`
3. legacy `themepatcher.sh`

Recipes will include:

- `just install` — import or update the theme in the user's HyDE installation;
- `just validate` — run repository validation without modifying user config;
- `just list-wallpapers` — print wallpaper names and dimensions.

The README will document:

```bash
git clone "$REPOSITORY_URL" vesper-hyde-theme
cd vesper-hyde-theme
just validate
just install
```

`REPOSITORY_URL` will be described as the published Git URL chosen by the
maintainer. Until a remote is configured, the README will lead with validation
and installation from the current local directory. It will also document the
direct local import fallback for users without `just`.

## Validation

`scripts/validate-theme.sh` will fail on any of the following:

- missing required directory or theme file;
- incorrect theme directory name;
- missing or incorrectly prefixed GTK archive;
- incorrect first-line destination directive in a `*.theme` file;
- a mismatch between Kitty and Ghostty ANSI palettes;
- missing or broken `wall.set`;
- missing or broken `wall.hyprlock.png`;
- a `wall.set` link that is absolute;
- a `wall.hyprlock.png` link that is absolute;
- wallpaper count other than ten;
- unreadable or corrupt wallpaper files;
- wallpaper below 1920×1080;
- unsupported wallpaper extension;
- shell syntax errors in repository scripts;
- missing required Vesper palette values from the relevant configuration files.

Verification before completion will include:

- `shellcheck` for shell scripts;
- `bash -n` for shell syntax;
- image decoding and dimension checks with ImageMagick;
- archive listing and extraction to a temporary directory;
- `just validate`;
- a temporary-HOME import simulation or equivalent copy verification that does
  not alter the user's active HyDE configuration.

If the local HyDE CLI cannot safely run against a temporary HOME, structural
validation and a simulated importer filesystem test will be used instead, and
that limitation will be reported.

## Error Handling

- Installer recipes will stop immediately on an import failure.
- Validation output will identify the exact missing or invalid asset.
- Optional commands such as ImageMagick inspection will be checked before use
  and produce an actionable dependency message when absent.
- Theme installation will not delete or rewrite unrelated themes.
- The validation command will never write outside the repository or a temporary
  directory.

## Scope Boundaries

This project ports the desktop theme and wallpapers. It does not install or
configure:

- VS Code or Neovim themes;
- Omarchy;
- user keybindings;
- monitor layouts;
- application packages;
- an SDDM theme;
- third-party icon, cursor, or font packs.

These can be added later without changing the core HyDE theme contract.

## Licensing

The distributable repository will use GPL-3.0 because `Vesper-Gtk` is a
recolored derivative of HyDE's GPL-3.0 `Wallbash-Gtk` theme. Original
configuration and scripts are contributed under the same repository license to
keep redistribution simple. The upstream Omarchy wallpaper remains separately
credited and is not claimed to be relicensed by this repository.

## Completion Criteria

The work is complete when:

1. the repository contains the documented structure;
2. all ten wallpapers are present and valid;
3. the original Omarchy wallpaper is credited;
4. desktop and lock-screen wallpaper links are valid and portable;
5. Kitty and Ghostty expose matching terminal palettes;
6. all theme files reflect the canonical Vesper palette;
7. the GTK archive can be extracted and its top-level directory matches
   `$GTK_THEME`;
8. `just validate` passes;
9. shell and image checks pass;
10. the install path is documented and the temporary installation simulation
   succeeds.
