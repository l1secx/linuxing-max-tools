# Linuxing Max · tools

Optional setup for the [Linuxing Max](https://github.com/l1secx/linuxing-max)
Omarchy theme: the wallpaper switcher, the soft glass look, terminal
translucency, eza colours, GTK overrides, and the palette/wallpaper
generators.

The theme repository is deliberately **code-free** — Omarchy's theme installer
clones it, keeps its colour and config data, and never runs code from it. That
is why these scripts live in a separate repository: a theme may not ship
scripts, hooks, plugins, widgets, installers or build tools.

## Install

Install the theme first if you have not already:

```bash
omarchy theme install https://github.com/l1secx/linuxing-max
```

Then run the optional bootstrap:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/l1secx/linuxing-max-tools/main/bootstrap.sh)
```

Or clone this repository and run it locally:

```bash
git clone https://github.com/l1secx/linuxing-max-tools
cd linuxing-max-tools
./install.sh
```

The bootstrap is idempotent. Re-run it after updating the theme; or let the
generated `~/.config/omarchy/hooks/theme-set.d/linuxing-max.hook` do it
automatically when `omarchy theme set` / `omarchy theme update` applies the
theme.

Useful commands:

```bash
linuxing-scheme            # next wallpaper
linuxing-scheme recon      # jump to one by name
linuxing-scheme prev       # previous
linuxing-scheme list       # show them
```

## What it installs

- `linuxing-scheme` on `~/.local/bin` (wallpaper switcher; the palette stays
  green).
- `~/.config/hypr/looknfeel.lua` — rounded squircle corners, glassmorphism
  blur, soft shadows, reduced window opacity and the full animation set.
- foot terminal translucency (`alpha=0.82`) inside managed markers in
  `~/.config/foot/foot.ini`.
- eza file-kind colours at `~/.config/eza/theme.yml`.
- GTK colour overrides symlinked at `~/.config/gtk-{3,4}.0/gtk.css` to the
  staged Omarchy theme, so they follow `omarchy theme set`.
- A theme-set hook that re-applies the look after a theme update.

Existing files are backed up as `*.pre-linuxing` where relevant.

## Uninstall

```bash
./install.sh --uninstall
```

This removes what the installer added and restores backups. `--no-hook` skips
the theme-set hook during install.

## Layout

```
linuxing-max-tools/
├── bootstrap.sh               # curl one-liner; installs theme + fetches tools
├── install.sh                 # optional setup + theme-set hook
├── linuxing-bootstrap         # switcher/look/terminal/eza/GTK installer
├── linuxing-scheme            # wallpaper switcher
├── linuxing_generate.py       # green palette renderer
├── generate-wallpapers.sh     # procedural wallpaper + thumbnail generator
├── looknfeel.lua.example      # Hyprland soft-glass source
├── linuxing-foot.ini.example  # foot translucency source
└── template/                  # palette/config templates
```

## Rendering the palette

The theme's `colors.toml`, `shell.toml`, `waybar.css`, `hyprland.conf`,
`gtk.css`, `gtk-3.0/gtk.css`, `gtk-4.0/gtk.css` and `chromium.theme` are
rendered from `template/*`. The renderer defaults to a sibling
`../linuxing-max` checkout, then to the installed Omarchy theme:

```bash
python3 linuxing_generate.py --theme-dir ~/path/to/linuxing-max
```

Regenerate the bundled wallpapers and README thumbnails (needs ImageMagick 7
and JetBrainsMono Nerd Font):

```bash
./generate-wallpapers.sh --theme-dir ~/path/to/linuxing-max
```

## License

MIT — see [LICENSE](LICENSE). The wallpapers are original procedural artwork
generated for the theme.
