# Attribution

## Omarchy Vesper

The palette, terminal color ordering, square-corner direction, and original
wallpaper are derived from:

- Project: [Omarchy Vesper Theme](https://github.com/Zheonatan/omarchy-vesper-theme)
- Author credited upstream: Ruan Alberto Silva / Zheonatan
- Original wallpaper:
  `backgrounds/Picsart_25-09-23_23-22-16-853.jpg`
- Included as: `wallpapers/01-omarchy-original.jpg`
- SHA-256:
  `cf754e1a6a8a31e4fa8f3bf861dec197a9e3b121f953b24faa8c7771d5f2d14b`

The upstream theme repository did not contain an explicit license when this
theme was assembled on 2026-07-16. The original wallpaper is included at the
user's request for their personal HyDE theme and is not claimed to be
relicensed under this repository's GPL-3.0 license. Ask the upstream author
before redistributing that image independently.

## HyDE Wallbash-Gtk

`Source/arcs/Gtk_Vesper-Gtk.tar.gz` is a recolored and renamed derivative of
HyDE's `Wallbash-Gtk` theme.

- Project: [HyDE](https://github.com/HyDE-Project/HyDE)
- License: GPL-3.0
- Local source used to build this package:
  `/home/kitsunekode/.local/share/themes/Wallbash-Gtk`
- Changes: Vesper color remapping, theme rename, deterministic archive build

The build is reproducible with `scripts/build-gtk-arc.sh`.

## Kvantum

The complete Kvantum component structure is based on the locally installed
HyDE `Graphite Mono` theme:

`/home/kitsunekode/.config/hyde/themes/Graphite Mono/kvantum`

The original theme credits Prasanth Rangan. Colors were remapped to the Vesper
palette while retaining the square-corner component geometry.

## Generated Wallpapers

The following wallpapers were generated specifically for this repository using
OpenAI's built-in image-generation tool, then normalized to 3840×2160:

- `02-mint-platform.jpg`
- `03-peach-rooftop.jpg`
- `04-rain-coral-street.jpg`
- `05-mint-megacity.jpg`
- `06-coral-night-market.jpg`
- `07-luminous-planes.jpg`
- `08-vesper-orbits.jpg`
- `09-twilight-ridge.jpg`
- `10-vesper-signal.jpg`

Their prompts required original non-franchise characters, no named-artist
imitation, no logos, no text, and no watermarks.

## Wallpaper Manifest

```text
cf754e1a6a8a31e4fa8f3bf861dec197a9e3b121f953b24faa8c7771d5f2d14b  01-omarchy-original.jpg
eefa7f3b717a0981ee4f7f9092dca4db323b03891ade9d2efe48e4eee9949a59  02-mint-platform.jpg
87fd7121d612ffe58643e17f9bcaac46e309c5bd600493d624a6e58d17f97ec0  03-peach-rooftop.jpg
6251b53fd0bc8bc68cc9d4fd4720413e4d281a15c164660f2b014fdde573e76c  04-rain-coral-street.jpg
5713bca3c73cede8f2f36b8376d2b2bb3b3b6ba69c2f952459db1e60531c4bd2  05-mint-megacity.jpg
f53963c7e76b82d1e6dc89d92ebbfb5caf7135ff2b037810755a0efd035ad7a0  06-coral-night-market.jpg
e5480aca68a713edbe5c530674c374b7974431bb0f46872fcf4d130280b9eb53  07-luminous-planes.jpg
e532fbdefe1d09f1acfd2db3f0f1be08f9d4387d39875204890aabb95c608ea5  08-vesper-orbits.jpg
9bf265e8cf91dbf2371f6d4fd25fbf608fda8a77670ddf6f9e3850e0d2dad7ba  09-twilight-ridge.jpg
b5b650d4337594c97b9ca00440d3ef0d7d3b61b9226c356645b022fb4f20c722  10-vesper-signal.jpg
```

