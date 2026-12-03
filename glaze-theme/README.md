# Glaze

A Liquid Glass theme for Obsidian, with built-in support for the Notebook Navigator plugin.

The note sits on the window. Sidebars, menus, dialogs and controls are glass that floats above it: a translucent fill, a bright top edge, a soft shadow and generous radii. Colour comes from your Obsidian accent.

- **Sidebars.** Glass panels docked to the window edges.
- **Capsule controls.** Tabs, buttons, dropdowns, search fields and the status bar are capsules.
- **Notebook Navigator.** Both panes are clear and take the sidebar's glass. Folders use a neutral selection with accent icons; the selected note uses an accent-tinted fill.
- **Translucent window.** With Translucent window on (Settings, Appearance) the blurred desktop shows through the whole window, note included. No blur filter runs in that mode: on macOS one backdrop-filter anywhere in a see-through window stops redrawn areas being cleared, and the previous note ghosts through the next.
- **Dark and light**, and it follows reduced motion, reduced transparency and increased contrast.

## Install

```bash
./install.sh "/path/to/vault"
```

This copies the theme into `.obsidian/themes/Glaze` and the options plugin into `.obsidian/plugins/glaze-settings`. Then pick **Glaze** under Settings, Appearance, and enable **Glaze Settings** under Settings, Community plugins. On macOS the plugin turns on Obsidian's **Translucent window** setting the first time it runs; without the plugin, turn it on yourself under Appearance.

Load the theme one way only. If a plugin injects the theme's CSS as well as Appearance loading it, every rule is applied twice.

macOS draws the blur behind the window in the system appearance, not Obsidian's, so dark mode on a light Mac would look grey. Glaze Settings fixes this by setting Obsidian's app appearance to match its colour scheme (**Match glass to colour scheme**, on by default, applies to all Obsidian windows). Without the plugin, Glaze keeps the window denser (at least 0.82) in that case.

## Options

Glaze does not use the Style Settings plugin. Its options are in the Glaze Settings plugin (`glaze-settings/`), under Settings, Glaze Settings. The theme works without it, using the defaults.

| Option | Range |
| --- | --- |
| Style | Glass (default) or Milk Glass |
| Match icon size to hierarchy level | on by default |
| Window opacity | 0 to 100% (default 0%) |
| Match glass to colour scheme | on by default, macOS |
| Note background | 0 to 100% (default 0%) |
| Accent tint | 0 to 100% (default 0%) |
| Accent colour | Glaze blue (default), Obsidian accent or Custom |
| Icon colour | Accent (default), Neutral or Custom |
| Line width | 560 to 1000 px (default 720) |

Notebook Navigator's own Style Settings entries override Glaze, so clear them if the navigator does not match.

## Files

`theme.css` and `manifest.json` are what Obsidian loads as the theme; `glaze-settings/` is the options plugin. Both are written by hand and have no build step.

## License

MIT.
