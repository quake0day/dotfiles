# dotfiles

My system configurations across platforms.

## Windows

### `windows/WindowSnap.ahk`

AutoHotkey v2 script for window management hotkeys:

| Hotkey | Action |
|--------|--------|
| `Alt+1` | Snap window to left half (multi-monitor aware) |
| `Alt+2` | Snap window to right half (multi-monitor aware) |
| `Alt+M` | Maximize window |
| `Alt+Enter` | Launch Windows Terminal |
| `Alt+W` | Close active window |

#### Setup

1. Install AutoHotkey v2: `winget install AutoHotkey.AutoHotkey`
2. Copy `WindowSnap.ahk` to `Documents/`
3. Create a shortcut in `shell:startup` for auto-start
