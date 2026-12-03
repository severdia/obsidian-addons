# Quick Find

A palette for searching a whole Obsidian vault. Open it, type, and pick a note
from the list. Built for phones and tablets, where it can replace the command
palette on the pull-down gesture; it works the same on a Mac.

- Note names, folders, aliases, headings and tags match as you type.
- Note text is searched in the background, newest notes first. Text matches
  join the list a moment later, each with a short excerpt.
- Several words find notes that contain all of them, in any order.
- With nothing typed, the list shows recently opened notes.
- Choosing a result opens the note at the matching line or heading and, if
  Notebook Navigator is installed, selects the note there.

Nothing is written to disk. Note text is held in memory only while Obsidian
is running, within a fixed allowance that is smaller on phones and tablets.

## Install

```sh
./install.sh "/path/to/vault"
```

This copies `main.js`, `manifest.json` and `styles.css` into
`.obsidian/plugins/quick-find`. It does not enable the plugin: restart
Obsidian, then turn on **Quick Find** under Settings, Community plugins.
Do this on each device once the vault has synced.

## Open it with the pull-down gesture (iPhone and iPad)

Obsidian calls the pull-down gesture the mobile Quick Action. By default it
opens the command palette.

1. Open Settings and tap **Interface**.
2. Scroll to the **Mobile** section.
3. Next to **Configure mobile Quick Action**, tap **Configure**.
4. In the list that opens ("Select Quick Action..."), choose
   **Quick Find: Search vault**.

Pulling down on a note now opens Quick Find. The Mobile section only appears
on phones and tablets, and Quick Find has to be enabled on that device for
its command to be in the list. These labels are from Obsidian 1.16.

## Open it on a Mac

Use the magnifier icon in the ribbon, or assign a hotkey to
**Quick Find: Search vault** under Settings, Hotkeys. Hold Cmd while choosing
a result to open it in a new tab.

## Settings

| Setting | Default | What it does |
| --- | --- | --- |
| Search inside notes | On | Also match the text of notes, not only names, folders, aliases, headings and tags. |
| Show the note in Notebook Navigator | On | After opening a result, select it in Notebook Navigator. Does nothing if Notebook Navigator is not installed. |
| Show the side drawer after opening a note | Off | Off: the note opens on its own and the drawer (the sidebar on a Mac) stays as it was. On: the drawer opens next to the note with the file browser in front. |
| Include other files | Off | Also list images, PDFs and other attachments by name. |

## Limits

- Files that Obsidian is set to exclude (Settings, Files and links, Excluded
  files) are left out.
- The text of notes larger than about 1.5 million characters is not searched;
  they still match by name.
- The first text search after starting Obsidian reads notes from disk and is
  the slowest. Later searches reuse what is already in memory.
