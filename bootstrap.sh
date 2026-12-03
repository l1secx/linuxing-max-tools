#!/usr/bin/env bash
# ============================================================================
#  Linuxing Max · one-command install
#
#  Installs the code-free theme through Omarchy's own installer, fetches these
#  tools (the extra look and the wallpaper switcher) into a stable data
#  directory, and runs the bootstrap. Run it without cloning first:
#
#    bash <(curl -fsSL https://raw.githubusercontent.com/l1secx/linuxing-max-tools/main/bootstrap.sh)
#
#  The theme itself lives in a separate, code-free repository:
#  https://github.com/l1secx/linuxing-max
#
#  Environment:
#    LINUXING_THEME_REPO   theme git URL (default: the public linuxing-max repo)
#    LINUXING_TOOLS_REPO   tools git URL (default: the public linuxing-max-tools repo)
#    LINUXING_THEME_DIR    installed theme directory override
#    LINUXING_SKIP_THEME   set to 1 to skip `omarchy theme install`
# ============================================================================
set -euo pipefail

THEME_REPO="${LINUXING_THEME_REPO:-https://github.com/l1secx/linuxing-max.git}"
TOOLS_REPO="${LINUXING_TOOLS_REPO:-https://github.com/l1secx/linuxing-max-tools.git}"
THEME_DIR="${LINUXING_THEME_DIR:-$HOME/.config/omarchy/themes/linuxing-max}"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/linuxing-max"
TOOLS_DIR="$DATA_DIR/tools"

self="${BASH_SOURCE[0]:-}"
self_dir=""
if [[ -f $self ]]; then
  self_dir="$(cd -- "$(dirname -- "$self")" && pwd)"
fi

# A normal checkout can bootstrap itself; only the curl one-liner needs to
# clone the tools. The cache is the one path the theme-set hook knows about.
if [[ -n $self_dir && -f "$self_dir/install.sh" && $self_dir != "$TOOLS_DIR" ]]; then
  INSTALL="$self_dir/install.sh"
else
  if [[ -d $TOOLS_DIR/.git ]]; then
    echo "Updating Linuxing Max tools in $TOOLS_DIR …"
    git -C "$TOOLS_DIR" pull --ff-only --quiet || echo "! could not update; using the existing checkout." >&2
  else
    echo "Fetching Linuxing Max tools into $TOOLS_DIR …"
    rm -rf "$TOOLS_DIR"
    mkdir -p "$DATA_DIR"
    git clone --quiet --depth 1 "$TOOLS_REPO" "$TOOLS_DIR"
  fi
  INSTALL="$TOOLS_DIR/install.sh"
fi

if [[ ${LINUXING_SKIP_THEME:-0} != 1 && ! -d $THEME_DIR ]]; then
  if ! command -v omarchy >/dev/null 2>&1; then
    echo "! omarchy is not on PATH; install Omarchy or set LINUXING_SKIP_THEME=1." >&2
    exit 1
  fi
  echo "Installing the Linuxing Max theme from $THEME_REPO …"
  omarchy theme install "$THEME_REPO"
fi

exec "$INSTALL" "$@"
