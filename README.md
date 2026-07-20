# My MPV Config

My personal [mpv](https://mpv.io/) configuration.

## Layout

| Path | Purpose |
| --- | --- |
| `mpv.conf` | Main player settings (hardware decoding, GPU output, auto-loading subs/audio, screenshots to desktop). |
| `input.conf` | Key bindings. |
| `script-opts/` | Configuration for scripts — currently `uosc.conf`. |
| `scripts/` | Lua scripts. |
| `fonts/` | Fonts used by scripts (uosc icons/textures). |
| `cache/` | Runtime cache (git-ignored). |

## Functions

| Function | Key | Description |
| --- | --- | --- |
| Modern UI | — | [uosc](https://github.com/tomasklaen/uosc) on-screen UI and menus. |
| Append URL | `Ctrl+v` | Append a URL from the clipboard to the playlist. |
| Toggle HDR | `h` | Toggle HDR/Dolby Vision target colorspace hints. |
| Mini mode | `Alt+m` | Toggle a small, always-on-top window. |
| Visualizer | `V` | Show audio visualizations for music / no-video files. |

## Where to put it

mpv looks for its config in a fixed location per OS. Clone the repo into the right path:

| OS | Config location |
| --- | --- |
| portable install | `portable_config/` next to mpv binary |
| Windows | `%APPDATA%\mpv` |
| Linux / Mac | `~/.config/mpv` |

## Clone

Linux / macOS:

```sh
git clone https://github.com/mirpri/MyMPVConfig.git ~/.config/mpv
```

Windows:

```powershell
git clone https://github.com/mirpri/MyMPVConfig.git "$env:APPDATA\mpv"
```

mpv picks up the config automatically on the next launch.
