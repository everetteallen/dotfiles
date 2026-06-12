# dotfiles

Personal system configuration scripts.

---

## macos-settings.zsh

Applies personal macOS 26 (Tahoe) system preferences via `defaults write` and related commands.

### What it does

**Finder**
- Disables "click wallpaper to hide windows" (Stage Manager behavior introduced in Sonoma)
- Shows all file extensions (e.g. `photo.jpg`, `document.pdf`)
- Auto-empties Trash after 30 days

**Appearance & Accessibility**
- Reduces transparency system-wide (solid backgrounds on menu bar, Dock, sidebars)
- Increases contrast (darkens borders around buttons, windows, and controls)
- Sets cursor size to 4× normal

**Menu Bar Background (manual step)**
- Opens System Settings → Menu Bar so you can toggle "Show Menu Bar Background" on — this setting can't yet be scripted safely

After writing all defaults, the script restarts Finder and SystemUIServer to apply changes immediately.

### Requirements

- macOS 26 (Tahoe) or newer (warns and continues on older versions)
- No third-party dependencies

### How to run

```zsh
chmod +x macos-settings.zsh
./macos-settings.zsh
```

### Restart note

Transparency and contrast changes require a **logout or restart** to fully apply. Cursor size may also need a re-login to render correctly.
