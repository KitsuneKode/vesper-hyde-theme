# Vesper HyDE Theme Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build and verify a complete HyDE `Vesper` theme with current local integrations, a genuinely recolored GTK archive, and ten ordered wallpapers.

**Architecture:** The repository is a HyDE starter-compatible package rooted at `Configs/.config/hyde/themes/Vesper`. Static theme adapters share one canonical Vesper palette across Hyprland, Kitty, Ghostty, Rofi, Waybar, Wallbash, GTK, and Kvantum. A repository validator enforces the importer contract and a temporary-HOME simulation verifies installation without changing the active user configuration.

**Tech Stack:** Bash, Just, Hyprland configuration, CSS/Rasi, Kitty and Ghostty theme formats, GTK CSS, Kvantum SVG/INI, ImageMagick, tar, HyDE `hydectl`.

## Global Constraints

- Installed theme name is exactly `Vesper`.
- GTK archive is exactly `Source/arcs/Gtk_Vesper-Gtk.tar.gz`.
- GTK archive top-level directory is exactly `Vesper-Gtk`.
- Canonical colors are `#101010`, `#161616`, `#232323`, `#343434`, `#3E3E3E`, `#D4D4D4`, `#FFFFFF`, `#A0A0A0`, `#99FFE4`, `#B8FFF0`, `#FFC799`, `#FFCFA8`, `#FF8080`, and `#FF9A9A`.
- Preserve the Omarchy Vesper ANSI color ordering exactly.
- Include `ghostty.theme`, `wall.set`, and `wall.hyprlock.png`.
- Do not include `animations.theme`, `hyprlock.theme`, `.sort`, icon archives, cursor archives, font archives, keybindings, monitor settings, or application installation.
- Include exactly ten wallpapers, numbered `01` through `10`.
- Wallpaper images must decode successfully and be at least 1920×1080.
- Generated anime imagery must use original non-franchise characters and must not imitate a named living artist.
- Validation and temporary installation must not alter `/home/kitsunekode/.config/hyde/themes`.
- The repository is newly initialized on `main` with no base commit, so worktree
  creation is not possible before the initial documentation commit. Work in
  this dedicated repository and create small commits at task boundaries.

---

### Task 1: Create the package contract and failing validator

**Files:**
- Create: `.gitignore`
- Create: `justfile`
- Create: `scripts/validate-theme.sh`
- Create: `scripts/simulate-install.sh`

**Interfaces:**
- Produces: `just validate`, `just simulate-install`, and `just list-wallpapers`.
- Consumes: no earlier task.

- [ ] **Step 1: Create the initial validator**

Implement `scripts/validate-theme.sh` as a strict Bash script with:

```bash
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
```

The script must check, in order:

1. required commands: `bash`, `file`, `identify`, `readlink`, `tar`;
2. required theme files: `hypr.theme`, `kitty.theme`, `ghostty.theme`,
   `rofi.theme`, `waybar.theme`, `theme.dcol`,
   `kvantum/kvantum.theme`, `kvantum/kvconfig.theme`,
   `gtk-4.0/gtk.css`, and `gtk-4.0/gtk-dark.css`;
3. required first lines:
   - Hyprland: `$HOME/.config/hypr/themes/theme.conf|> $HOME/.config/hypr/themes/colors.conf`
   - Kitty: `$HOME/.config/kitty/theme.conf|killall -SIGUSR1 kitty`
   - Ghostty: `$HOME/.config/ghostty/themes/hyde-active`
   - Rofi: `$HOME/.config/rofi/theme.rasi`
   - Waybar: `$HOME/.config/waybar/theme.css|${scrDir}/wbarconfgen.sh`
   - Kvantum SVG: `$HOME/.config/Kvantum/wallbash/wallbash.svg`
   - Kvantum config: `$HOME/.config/Kvantum/wallbash/wallbash.kvconfig`;
4. exactly ten regular wallpaper files with `.png`, `.jpg`, or `.jpeg`;
5. each wallpaper decodes with `identify` and is at least 1920×1080;
6. both wallpaper links exist, are relative, resolve inside `wallpapers/`,
   and point to regular files;
7. each canonical palette color appears in at least one relevant adapter;
8. Kitty and Ghostty expose the same sixteen ANSI values in the same order;
9. the GTK archive exists, lists cleanly, and has only `Vesper-Gtk` as its
   top-level directory;
10. repository scripts pass `bash -n`.

- [ ] **Step 2: Create the temporary installation simulator**

Implement `scripts/simulate-install.sh` to create a temporary HOME, copy the
theme payload into `$HOME/.config/hyde/themes/Vesper`, extract the GTK archive
into `$HOME/.local/share/themes`, and verify:

```bash
test -f "$temp_home/.config/hyde/themes/Vesper/hypr.theme"
test -L "$temp_home/.config/hyde/themes/Vesper/wall.set"
test -L "$temp_home/.config/hyde/themes/Vesper/wall.hyprlock.png"
test -f "$temp_home/.local/share/themes/Vesper-Gtk/index.theme"
```

Use `trap 'rm -rf "$temp_root"' EXIT` so the command leaves no files behind.

- [ ] **Step 3: Create the Just recipes**

The `justfile` must define:

```make
set shell := ["bash", "-euo", "pipefail", "-c"]

cwd := justfile_directory()
theme := "Vesper"

validate:
    "{{cwd}}/scripts/validate-theme.sh"

simulate-install:
    "{{cwd}}/scripts/simulate-install.sh"

list-wallpapers:
    @for image in "{{cwd}}/Configs/.config/hyde/themes/{{theme}}/wallpapers/"*; do \
        identify -format '%f\t%wx%h\n' "$image"; \
    done

install: validate
    @if command -v Hyde >/dev/null 2>&1; then \
        env FORCE_THEME_UPDATE=true Hyde theme import "{{theme}}" "{{cwd}}"; \
    elif command -v hydectl >/dev/null 2>&1; then \
        env FULL_THEME_UPDATE=true hydectl theme import --name "{{theme}}" --url "{{cwd}}"; \
    elif [[ -x "$HOME/HyDE/Scripts/themepatcher.sh" ]]; then \
        "$HOME/HyDE/Scripts/themepatcher.sh" "{{theme}}" "{{cwd}}"; \
    else \
        printf 'No supported HyDE theme importer was found.\n' >&2; \
        exit 1; \
    fi
```

- [ ] **Step 4: Run the validator and confirm the expected failure**

Run:

```bash
bash scripts/validate-theme.sh
```

Expected: non-zero exit with `FAIL: missing theme directory`.

---

### Task 2: Implement the core Vesper adapters

**Files:**
- Create: `Configs/.config/hyde/themes/Vesper/hypr.theme`
- Create: `Configs/.config/hyde/themes/Vesper/kitty.theme`
- Create: `Configs/.config/hyde/themes/Vesper/ghostty.theme`
- Create: `Configs/.config/hyde/themes/Vesper/rofi.theme`
- Create: `Configs/.config/hyde/themes/Vesper/waybar.theme`
- Create: `Configs/.config/hyde/themes/Vesper/theme.dcol`

**Interfaces:**
- Consumes: validation rules from Task 1.
- Produces: the color adapters used by all desktop surfaces.

- [ ] **Step 1: Add the Hyprland adapter**

Use `$GTK_THEME = Vesper-Gtk` and `$COLOR_SCHEME = prefer-dark`. Omit icon,
cursor, and font variables so the installed HyDE defaults remain in force.
Configure:

```ini
general {
    border_size = 2
    gaps_in = 5
    gaps_out = 20
    resize_on_border = true
    col.active_border = rgba(3e3e3eff)
    col.inactive_border = rgba(161616ff)
}

group {
    col.border_active = rgba(99ffe4ff)
    col.border_inactive = rgba(343434cc)
    col.border_locked_active = rgba(ffc799ff)
    col.border_locked_inactive = rgba(161616cc)
}

decoration {
    rounding = 0
    shadow:enabled = false
    blur {
        enabled = true
        size = 6
        passes = 3
        ignore_opacity = true
        xray = false
    }
}

layerrule = blur,waybar
```

- [ ] **Step 2: Add matching Kitty and Ghostty adapters**

Use the exact Omarchy palette:

```text
normal: 1C1C1C FF8080 99FFE4 FFC799 A0A0A0 FFCFA8 99FFE4 CFCFCF
bright: 505050 FF9A9A B8FFF0 FFCFA8 D0D0D0 FFB0B0 B8FFF0 FFFFFF
```

Kitty uses `color0` through `color15`; Ghostty uses `palette = 0=` through
`palette = 15=`. Both use background `#101010`, foreground `#D4D4D4`,
selection background `#232323`, and white cursor.

- [ ] **Step 3: Add Rofi and Waybar adapters**

Rofi variables:

```rasi
main-bg: #101010;
main-fg: #d4d4d4;
main-br: #343434;
main-ex: #99ffe4;
select-bg: #ffc799;
select-fg: #101010;
separatorcolor: transparent;
border-color: #343434;
```

Waybar variables:

```css
@define-color bar-bg rgba(16, 16, 16, 0.94);
@define-color main-bg #101010;
@define-color main-fg #d4d4d4;
@define-color wb-act-bg #99ffe4;
@define-color wb-act-fg #101010;
@define-color wb-hvr-bg #ffc799;
@define-color wb-hvr-fg #101010;
@define-color urgent-bg #ff8080;
@define-color urgent-fg #101010;
```

- [ ] **Step 4: Add the complete Wallbash map**

Create all 89 `dcol_*` assignments: `dcol_mode`, four `dcol_pry*`, four
`dcol_txt*`, thirty-six `dcol_*xa*`, and matching RGBA values. Use:

- group 1: charcoal ramp from `101010` to `D4D4D4`;
- group 2: mint ramp ending at `B8FFF0`;
- group 3: peach ramp ending at `FFCFA8`;
- group 4: coral ramp ending at `FF9A9A`.

Every RGBA value must use the HyDE opacity placeholder `\1`.

- [ ] **Step 5: Run the validator**

Run:

```bash
bash scripts/validate-theme.sh
```

Expected: failure moves past adapter checks and reports missing Kvantum, GTK,
or wallpapers.

---

### Task 3: Build complete Kvantum and Vesper GTK assets

**Files:**
- Create: `Configs/.config/hyde/themes/Vesper/kvantum/kvantum.theme`
- Create: `Configs/.config/hyde/themes/Vesper/kvantum/kvconfig.theme`
- Create: `Configs/.config/hyde/themes/Vesper/gtk-4.0/gtk.css`
- Create: `Configs/.config/hyde/themes/Vesper/gtk-4.0/gtk-dark.css`
- Create: `Source/arcs/Gtk_Vesper-Gtk.tar.gz`
- Create: `scripts/build-gtk-arc.sh`
- Create: `ATTRIBUTION.md`

**Interfaces:**
- Consumes: palette and `$GTK_THEME` from Task 2.
- Produces: importer-mandatory GTK archive and Qt/GTK surface colors.

- [ ] **Step 1: Create the reproducible GTK builder**

`scripts/build-gtk-arc.sh` must:

1. accept the source directory from `WALLBASH_GTK_SOURCE`, defaulting to
   `/home/kitsunekode/.local/share/themes/Wallbash-Gtk`;
2. copy it to a temporary `Vesper-Gtk` directory;
3. replace the source palette in all text files using exact substitutions:

```text
#1D2021 -> #101010
#1d2021 -> #101010
#1A1A1A -> #161616
#1a1a1a -> #161616
#FCFCFC -> #D4D4D4
#fcfcfc -> #d4d4d4
#D6D6D6 -> #99FFE4
#d6d6d6 -> #99ffe4
#F28B82 -> #FF8080
#f28b82 -> #ff8080
#81C995 -> #99FFE4
#81c995 -> #99ffe4
#FDD633 -> #FFC799
#fdd633 -> #ffc799
```

4. rewrite the theme name in `index.theme` to `Vesper-Gtk`;
5. copy GTK4 CSS into the Configs theme directory;
6. create `Source/arcs/Gtk_Vesper-Gtk.tar.gz` with top-level `Vesper-Gtk`.

- [ ] **Step 2: Build Kvantum from the local square-corner reference**

Use `/home/kitsunekode/.config/hyde/themes/Graphite Mono/kvantum` as the
structural source. Keep its complete component definitions and replace its
graphite palette with Vesper roles:

```text
window/base = #101010
alternate base = #161616
button/border = #343434
active highlight = #99FFE4
secondary highlight = #FFC799
text = #D4D4D4
bright text = #FFFFFF
disabled text = #A0A0A0
destructive = #FF8080
highlight text = #101010
```

The two files retain their required destination directive as line one.

- [ ] **Step 3: Build and inspect the GTK archive**

Run:

```bash
bash scripts/build-gtk-arc.sh
tar -tzf Source/arcs/Gtk_Vesper-Gtk.tar.gz | sed -n '1,20p'
```

Expected: every listed path begins with `Vesper-Gtk/`.

- [ ] **Step 4: Record third-party sources**

`ATTRIBUTION.md` must identify:

- Omarchy Vesper by Zheonatan/Ruan Alberto Silva as the palette and original
  wallpaper source;
- HyDE Wallbash-Gtk as the GTK structural source;
- Graphite Mono as the local Kvantum structural reference;
- all generated wallpaper assets as newly created for this theme.

- [ ] **Step 5: Run validation**

Run:

```bash
bash scripts/validate-theme.sh
```

Expected: failure moves past GTK and Kvantum checks and reports missing
wallpapers or links.

---

### Task 4: Create the ordered wallpaper collection

**Files:**
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/01-omarchy-original.jpg`
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/02-mint-platform.png`
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/03-peach-rooftop.png`
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/04-rain-coral-street.png`
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/05-mint-megacity.png`
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/06-coral-night-market.png`
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/07-luminous-planes.png`
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/08-vesper-orbits.png`
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/09-twilight-ridge.png`
- Create: `Configs/.config/hyde/themes/Vesper/wallpapers/10-vesper-signal.png`
- Create: `Configs/.config/hyde/themes/Vesper/wall.set`
- Create: `Configs/.config/hyde/themes/Vesper/wall.hyprlock.png`

**Interfaces:**
- Consumes: canonical palette and attribution rules.
- Produces: exactly ten ordered wallpapers and portable default links.

- [ ] **Step 1: Add the upstream original**

Download the exact upstream file from:

```text
https://raw.githubusercontent.com/Zheonatan/omarchy-vesper-theme/main/backgrounds/Picsart_25-09-23_23-22-16-853.jpg
```

Save it unchanged as `01-omarchy-original.jpg` and record its SHA-256 digest in
`ATTRIBUTION.md`.

- [ ] **Step 2: Generate the nine original wallpapers**

Use the image generation skill with a shared art direction:

```text
16:9 desktop wallpaper, near-black #101010 world, restrained mint #99FFE4,
peach #FFC799 and coral #FF8080 practical lighting, soft warm-white detail,
cinematic negative space, no text, no logos, no watermark, no copyrighted
character, no imitation of a named artist, desktop chrome must remain readable.
```

Apply the individual subjects encoded by the filenames: anime platform, anime
rooftop, anime rain street, megacity, night market, luminous planes, abstract
orbits, twilight ridge, and geometric signal.

- [ ] **Step 3: Normalize images**

Use ImageMagick to auto-orient, crop to 16:9, resize to 3840×2160, remove
metadata, and write optimized output. Do not upscale the upstream original if
it already exceeds the minimum; preserve its pixels unchanged.

- [ ] **Step 4: Create portable links**

Create:

```bash
ln -s wallpapers/02-mint-platform.png Configs/.config/hyde/themes/Vesper/wall.set
ln -s wallpapers/08-vesper-orbits.png Configs/.config/hyde/themes/Vesper/wall.hyprlock.png
```

- [ ] **Step 5: Validate wallpapers**

Run:

```bash
just list-wallpapers
just validate
```

Expected: ten numbered images at 1920×1080 or larger and all validation checks
pass.

---

### Task 5: Document installation and verify the real package path

**Files:**
- Create: `README.md`
- Create: `LICENSE`
- Modify: `ATTRIBUTION.md`
- Modify: `.gitignore`

**Interfaces:**
- Consumes: all built package files.
- Produces: install instructions and final evidence.

- [ ] **Step 1: Write installation documentation**

README sections:

1. preview and palette;
2. included integrations;
3. wallpaper list;
4. prerequisites: HyDE, `just`, ImageMagick only for development;
5. local install:

```bash
cd /home/kitsunekode/Projects/themes/vesper-hyde-theme
just validate
just install
```

6. published repository install using `REPOSITORY_URL`;
7. manual fallback:

```bash
hydectl theme import --name Vesper --url "$PWD"
```

8. update/reinstall instructions;
9. attribution and license note for the upstream wallpaper.

- [ ] **Step 2: Add licensing**

Use GPL-3.0 for the distributable repository because `Vesper-Gtk` is a
recolored derivative of HyDE's GPL-3.0 `Wallbash-Gtk` theme. State clearly that
the upstream Omarchy wallpaper remains credited to its source and is not
claimed to be relicensed by this repository.

- [ ] **Step 3: Run static verification**

Run:

```bash
bash -n scripts/*.sh
shellcheck scripts/*.sh
just validate
just simulate-install
```

Expected: all commands exit zero.

- [ ] **Step 4: Verify the installed importer contract without mutating the active theme**

Run the local structural importer logic against a temporary HOME or use the
simulator if `hydectl` cannot be isolated. Confirm:

```text
Configs/.config/hyde/themes/Vesper exists
Gtk_Vesper-Gtk.tar.gz extracts as Vesper-Gtk
$GTK_THEME resolves to Vesper-Gtk
wall.set resolves to an included wallpaper
wall.hyprlock.png resolves to an included wallpaper
```

- [ ] **Step 5: Inspect final package size and tree**

Run:

```bash
du -sh .
find Configs Source scripts -maxdepth 6 -print | sort
```

Expected: no cache directories, temporary files, untracked build directories,
or broken links.

- [ ] **Step 6: Commit and check repository state**

Run:

```bash
git add .
git commit -m "feat: add installable Vesper HyDE theme"
git status --short
```

Expected: the commit succeeds and `git status --short` prints no output.
