#!/bin/sh
# Copy the Quick Find plugin into a vault.
# Usage: ./install.sh "/path/to/vault"
# It does not enable the plugin: turn it on under Settings, Community plugins.
set -eu
[ $# -eq 1 ] || { echo "usage: $0 /path/to/vault" >&2; exit 1; }
here=$(cd "$(dirname "$0")" && pwd)
[ -d "$1/.obsidian" ] || { echo "not an Obsidian vault: $1" >&2; exit 1; }
plugin="$1/.obsidian/plugins/quick-find"
mkdir -p "$plugin"
cp "$here/main.js" "$here/manifest.json" "$here/styles.css" "$plugin/"
echo "installed Quick Find into $plugin"
