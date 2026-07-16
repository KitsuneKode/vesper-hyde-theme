# Vesper Geometry and HyDE Gallery Polish Design

## Goal

Polish the existing Vesper HyDE theme with One Dark's more space-efficient
window geometry, improve repository documentation and automated validation,
publish the theme at `KitsuneKode/vesper-hyde-theme`, and submit it to the
official HyDE Gallery.

## Sources of Truth

- Current Vesper repository and validator.
- Local One Dark reference:
  `/home/kitsunekode/.config/hyde/themes/One Dark`.
- HyDE theme documentation:
  <https://hydeproject.pages.dev/en/theming/making-themes/>.
- HyDE Gallery contribution instructions:
  <https://github.com/HyDE-Project/hyde-gallery/blob/master/CONTRIBUTING.md>.
- HyDE Gallery metadata:
  <https://github.com/HyDE-Project/hyde-gallery/blob/master/hyde-themes.json>.

The local One Dark theme controls only the revised window dimensions. Vesper's
existing palette, adapters, wallpapers, GTK theme, and Kvantum styling remain
the visual source of truth.

## Window Geometry

Update `Configs/.config/hyde/themes/Vesper/hypr.theme` to use:

```ini
general {
    border_size = 2
    gaps_in = 4
    gaps_out = 10
    resize_on_border = true
}

decoration {
    rounding = 2
}
```

These values exactly match the local One Dark reference for inner gaps, outer
gaps, border size, and rounding.

The following Vesper behavior remains unchanged:

- active border `#3E3E3E`;
- inactive border `#161616`;
- mint active group border;
- peach locked-active group border;
- existing blur settings;
- disabled shadow;
- Waybar blur layer rule;
- dwindle behavior inherited from the user's HyDE configuration.

The theme will not copy One Dark's old duplicate shadow syntax, cursor package,
GTK package, transparent Waybar background, or explicit layout override.

## Validation

`scripts/validate-theme.sh` will gain explicit geometry assertions for:

- `border_size = 2`;
- `gaps_in = 4`;
- `gaps_out = 10`;
- `rounding = 2`.

The checks must ignore normal whitespace differences while requiring the exact
numeric values.

All existing validation remains mandatory:

- ten 3840×2160 wallpapers;
- portable wallpaper links;
- complete Wallbash mapping;
- Kitty/Ghostty palette parity;
- valid `Vesper-Gtk` archive;
- shell syntax checks;
- temporary installation simulation.

## README

Replace the current local-first README with a public-repository-first document.

### Opening

- Clear one-sentence description.
- Existing `preview.jpg`.
- Compact feature summary.
- Canonical palette table.

### Installation

Primary public installation:

```bash
hydectl theme import \
    --name Vesper \
    --url https://github.com/KitsuneKode/vesper-hyde-theme
hydectl theme set Vesper
```

Alternative `just install` instructions remain for cloned development copies.

### Content

The README will accurately document:

- Hyprland geometry and group-border styling;
- Kitty and Ghostty;
- Rofi and Waybar;
- Wallbash;
- GTK2/3/4 and supported desktop-shell assets;
- Kvantum;
- desktop and lock-screen wallpaper defaults;
- ten wallpaper names;
- validation commands;
- GTK archive reproduction;
- credits, licensing, and the special upstream-wallpaper caveat.

It will not claim icon, cursor, font, animation, Hyprlock-layout, SDDM, editor,
or application-package support.

### Gallery

After the contribution PR exists, add a Gallery section linking to the official
HyDE Gallery and the pull request. Before the PR exists, the publication commit
may state that a Gallery submission is being prepared; this wording must be
updated in the same work cycle after PR creation.

## GitHub Validation

Add `.github/workflows/validate.yml`.

The workflow will:

- run on pushes to `main` and pull requests;
- use the latest stable Ubuntu runner;
- install `imagemagick` and `shellcheck`;
- run `bash -n scripts/*.sh`;
- run `shellcheck scripts/*.sh`;
- run `bash scripts/validate-theme.sh`;
- run `bash scripts/simulate-install.sh`.

It will not attempt to run a live HyDE desktop or mutate a runner's graphical
configuration.

## Repository Publication

Create a public GitHub repository:

`https://github.com/KitsuneKode/vesper-hyde-theme`

Use the existing local `main` branch as the source, add it as `origin`, and push
the full commit history.

Before pushing:

- validation must pass;
- Git must be clean;
- README public URLs must be correct;
- no temporary importer files may be tracked;
- the repository size must remain reasonable for ten 4K wallpapers.

## HyDE Gallery Submission

Fork `HyDE-Project/hyde-gallery` under `KitsuneKode` if the fork does not
already exist.

Create a dedicated contribution branch named:

`add-vesper-theme`

### Preview

Add:

`Vesper/preview.jpg`

The source is this repository's `preview.jpg`. Recompress it only if needed;
preserve legibility and avoid unnecessary quality loss.

### Metadata

Append this exact object to `hyde-themes.json` while preserving valid JSON:

```json
{
  "THEME": "Vesper",
  "LINK": "https://github.com/KitsuneKode/vesper-hyde-theme",
  "OWNER": "https://github.com/KitsuneKode",
  "DESCRIPTION": "Near-black Vesper theme with mint, peach, and coral accents.",
  "COLORSCHEME": [
    "#101010",
    "#99FFE4"
  ]
}
```

Run the Gallery's `python generate_readme.py` and include its generated README
changes when they are deterministic and limited to the new theme.

### Pull Request

Push the branch to the user's Gallery fork and open a pull request against:

- repository: `HyDE-Project/hyde-gallery`;
- base branch: `master`;
- title: `Add Vesper theme`;
- body: summarize the palette, integrations, wallpaper count, validation, and
  upstream Omarchy inspiration.

Do not merge the pull request or alter unrelated Gallery entries.

## Error Handling

- Stop publication if local validation fails.
- Stop Gallery submission if `Vesper` appears in the live metadata before the
  pull request is opened.
- Stop before repository creation if a different repository already occupies
  `KitsuneKode/vesper-hyde-theme`.
- If the Gallery generator changes unrelated content, exclude those unrelated
  changes and document the generator discrepancy.
- If GitHub authentication or network access fails, preserve the local
  gallery-ready changes and report the exact remaining command.

## Verification

Before completion:

1. run `bash -n scripts/*.sh`;
2. run `shellcheck scripts/*.sh`;
3. run `bash scripts/validate-theme.sh`;
4. run `bash scripts/simulate-install.sh`;
5. run an isolated real `hydectl theme import`;
6. verify the published repository is public and resolves;
7. verify the Gallery fork branch contains only the intended metadata, preview,
   and generated README changes;
8. verify the pull request targets `HyDE-Project/hyde-gallery:master`;
9. verify both local repositories are clean.

## Completion Criteria

The work is complete when:

- Vesper uses One Dark's `4 / 10 / 2` geometry;
- the validator enforces that geometry;
- the README is public-installation ready and accurate;
- GitHub Actions validation exists;
- `KitsuneKode/vesper-hyde-theme` is public and current;
- the HyDE Gallery pull request is open with correct metadata and preview;
- all local and isolated-import verification passes.
