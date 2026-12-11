# Lavender Tokyo Night

![Windows 11](https://img.shields.io/badge/OS-Windows%2011-a5a3d4?style=for-the-badge&logo=windows11&logoColor=11101c&labelColor=2b2940)
![komorebi](https://img.shields.io/badge/WM-komorebi-c2c2f4?style=for-the-badge&labelColor=2b2940&color=c2c2f4)
![PowerShell](https://img.shields.io/badge/Shell-PowerShell%207-a5a3d4?style=for-the-badge&logo=powershell&logoColor=11101c&labelColor=2b2940)

Personal configuration for **Windows 11 (Lavender Tokyo Night)** managed using `install.ps1`.

---

## Preview

| Homescreen (komorebi + YASB) |
| :---: |
| ![Homescreen](screenshots/desktop.png) |
| Terminal (fastfetch + PowerShell 7) |
| ![Terminal](screenshots/terminal.png) |
| Editor Neovim (NvChad) |
| ![Neovim](screenshots/nvim.png) |
| Music (Spicetify) |
| ![Spotify](screenshots/spotify.png) |

---

## Main Components

| Component | Description | Location |
| :--- | :--- | :--- |
| **Window Manager** | komorebi (Lavender borders) | `komorebi/` |
| **Status Bar** | YASB (Translucent power menu & bar) | `yasb/` |
| **System Fetch** | fastfetch (Lavender Tokyo Night) | `fastfetch/` |
| **Terminal & Shell** | Windows Terminal + PowerShell 7 (Purple theme) | `terminal/` & `powershell/` |
| **Editor** | Neovim (NvChad) | `nvim/` |
| **Keybindings** | AutoHotkey | `keybinds/` |
| **Launcher** | Flow Launcher (Lavender theme) | `flow-launcher/` |
| **Apps & Music** | Spicetify (TUI Lavender) + Vencord (Lavender) | `spicetify/` & `discord/` |
| **Context Menu** | Nilesoft Shell | `nilesoft-shell/` |

---

## Keybindings

Main shortcuts are handled via AutoHotkey (`keybinds/*.ahk`) for `komorebi` and desktop apps:

| Shortcut | Action |
| :--- | :--- |
| `Win + /` | Keybind cheat sheet popup |
| `Win + T` / `W` / `Shift + W` / `C` / `E` | Terminal / Chrome / Chrome Incognito / Code / Explorer |
| `Win + D` / `Win + M` | Scratchpad Discord / Spotify (80% centered) |
| `Win + B` | Toggle YASB bar |
| `Win + 1`..`9` (`Win + Alt + 1`..`9`) | Focus workspace (`Move window to workspace`) |
| `Win + Q` / `F` / `V` | Close / Monocle / Float window |
| `Win + Arrow` | Focus window (`+Shift` move, `+Alt` resize) |
| `Win + .` / `,` (`+Shift`) | Cycle monitor (`Move window to monitor`) |
| `Win + Shift + R` | Retile komorebi |

---

## Prerequisites

`install.ps1` automatically installs required packages via `winget`, or you can install them manually:

- **Core:** [Windows Terminal](https://github.com/microsoft/terminal), [PowerShell 7](https://github.com/PowerShell/PowerShell), [Git](https://git-scm.com/), and a Nerd Font (`JetBrainsMono Nerd Font`)
- **Desktop & Tiling:** [komorebi](https://github.com/LGUG2Z/komorebi), [YASB](https://github.com/amnweb/yasb), [AutoHotkey v2](https://www.autohotkey.com/), and [Flow Launcher](https://www.flowlauncher.com/)
- **CLI & Editor:** [fastfetch](https://github.com/fastfetch-cli/fastfetch) and [Neovim](https://neovim.io/) ([NvChad](https://nvchad.com/))
- **App Themes & Context Menu:** [Spicetify](https://spicetify.app/), [Vencord](https://vencord.dev/), and [Nilesoft Shell](https://nilesoft.org/)

---

## Installation

Clone the repository and run `install.ps1` in PowerShell (run as Administrator so Nilesoft Shell can register its context menu):

```powershell
git clone https://github.com/kenniko/lavender-tokyo-night.git "$HOME\lavender-tokyo-night"
cd "$HOME\lavender-tokyo-night"
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Afterward, open **Spotify** and **Discord** once to sign in, then re-run `install.ps1` if needed to re-apply themes:

```powershell
cd "$HOME\lavender-tokyo-night"
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

---

## Credits

- **Inspiration & Layout:** Inspired by [Caelestia Hyprland](https://github.com/caelestia-dots/caelestia)
- **Theme:** Lavender & Tokyo Night palette (`#11101c`, `#c2c2f4`, `#dcdcf9`)
- **Ecosystem:** [fastfetch](https://github.com/fastfetch-cli/fastfetch), [komorebi](https://github.com/LGUG2Z/komorebi), [YASB](https://github.com/amnweb/yasb), [Windows Terminal](https://github.com/microsoft/terminal), [PowerShell](https://github.com/PowerShell/PowerShell), [AutoHotkey](https://www.autohotkey.com/), [Flow Launcher](https://www.flowlauncher.com/), [Nilesoft Shell](https://nilesoft.org/), [Spicetify](https://spicetify.app/), [Vencord](https://vencord.dev/), and [Neovim](https://neovim.io/) ([NvChad](https://nvchad.com/))
