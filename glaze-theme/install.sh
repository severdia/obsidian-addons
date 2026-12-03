#!/bin/sh
# Copy Glaze and its Glaze Settings plugin into a vault.
# Usage: ./install.sh "/path/to/vault"
# It does not change which theme is active or which plugins are enabled:
# pick Glaze under Settings, Appearance, and turn on Glaze Settings under
# Settings, Community plugins.
set -eu
[ $# -eq 1 ] || { echo "usage: $0 /path/to/vault" >&2; exit 1; }
here=$(cd "$(dirname "$0")" && pwd)
[ -d "$1/.obsidian" ] || { echo "not an Obsidian vault: $1" >&2; exit 1; }
theme="$1/.obsidian/themes/Glaze"
plugin="$1/.obsidian/plugins/glaze-settings"
mkdir -p "$theme" "$plugin"
cp "$here/theme.css" "$here/manifest.json" "$theme/"
cp "$here/glaze-settings/main.js" "$here/glaze-settings/manifest.json" "$plugin/"
echo "installed Glaze into $theme"
echo "installed Glaze Settings into $plugin"
