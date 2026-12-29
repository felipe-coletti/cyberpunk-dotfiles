# Cyberpunk Dotfiles

![The neon color changing across the whole theme](assets/gifs/neon.gif)

## Requirements

- Arch Linux
- Hyprland 0.56.2 or newer (the config uses Hyprland's Lua format)
- [Quickshell](https://quickshell.org), for the bar. It's on the AUR: the installer gets it with `yay` or `paru`; without either, install it yourself first

## Screenshots

![Desktop with the bar, Thunar, the widgets and the power menu](assets/screenshots/desktop.png)

![The kitty terminal with Neovim and yazi](assets/screenshots/terminal-neovim.png)

![The SDDM login screen](assets/screenshots/login.png)

## Installation

```bash
git clone https://github.com/felipe-coletti/cyberpunk-dotfiles ~/.cyberpunk-dotfiles
cd ~/.cyberpunk-dotfiles
./install.sh
```

Before copying anything, the installer backs up your current configs to `~/.dotfiles-backup-<date>`. It also renames your home folders to the system language (for example, `Pictures` becomes `Imagens` on a Portuguese system). A folder is left as is when one with the new name already exists.

It also installs the **SDDM** login screen theme and enables SDDM, replacing any other display manager (GDM, LightDM…). The change takes effect on the next boot.

## Neon color

The neon is white by default. To change it, press `SUPER + N` or click the palette icon on the bar and pick a color on the color wheel. The **Default** button goes back to white.

The login screen, the terminal and Neovim follow the chosen color too.

You can also apply a color from the terminal:

```bash
~/.config/neon/apply.sh 00ffcc
```

GTK apps that were already open (like Thunar) only change color after a restart. Open terminals, yazi and Neovim windows change right away.

## Terminal, yazi and Neovim

The [kitty](https://sw.kovidgoyal.net/kitty/) terminal uses the neon for the text, the cursor (which leaves a short trail when it jumps) and the selection. The other terminal colors are neon versions of the usual ones, so errors, diffs and file types stay easy to tell apart.

[yazi](https://yazi-rs.github.io) is the terminal file manager, next to Thunar: press `SUPER + SHIFT + E`, or run `yazi` in the terminal. Folders are in the neon and files are colored by type, with image, video and PDF previews. Its theme only uses the terminal colors, so it follows the neon too.

The `cyberpunk` Neovim colorscheme is monochrome, like the rest of the theme: code is told apart by brightness and style, and color is only used for errors, warnings and diffs. The installer only adds the colorscheme, so your Neovim config is kept. If you don't have one, it creates a minimal config that uses the theme. To use it in your own config:

```lua
vim.cmd.colorscheme("cyberpunk")
```

## Weather

The bar shows the weather next to the clock, from [Open-Meteo](https://open-meteo.com) (free, no account or API key). It works out of the box: the location comes from your IP, looked up on [ipinfo.io](https://ipinfo.io), and the units follow your country (°F in the US, °C elsewhere).

To set the city yourself, for example when you use a VPN, **right click the weather** and type the city. Choose **Automatic** in the same menu to go back to the location of your IP. You can also set it in `~/.config/quickshell/weather.conf`:

```bash
city="New York"
units="metric"    # or "imperial" for °F and mph; empty follows your country
```

Hover over it for details, and click it to refresh the weather and look up the location again. It updates every 15 minutes, and shows the last weather it got while offline. Your IP is sent to ipinfo.io to find the location (unless you set a city), and the coordinates to Open-Meteo to get the forecast.

## Notifications

Notifications pop up in the top right corner, under the bar, and are kept in the notification center until you close them. The bell on the right of the bar rings when one arrives; click it to open the center, with every notification and a button to clear them all. Click a notification to open it (for example, the chat it came from), or right click it to close it.

## Widgets

Two desktop widgets sit on the right of the screen, under the windows, in the neon color:

- **Now playing:** the cover, title and artist of the song that is playing, with buttons to skip and pause. It works with any player that supports MPRIS (Spotify, browsers, mpv...).
- **Tasks:** a task list in the style of my [to-do-list](https://github.com/felipe-coletti/to-do-list). Type a task and press Enter to add it, click the square to mark it as done and the × to remove it. Tasks are kept in `~/.local/share/cyberpunk-dotfiles/todo.txt` (one per line, done ones start with `x `), so you can also edit them by hand.

They're part of the Quickshell shell and follow the neon color live. To turn one off, remove its line from `~/.config/quickshell/widgets.conf` (or put `#` in front of it): it disappears right away, and your choice is kept on reinstall.

## Keybindings

`SUPER` is the Windows key.

| Keys | Action |
| --- | --- |
| `SUPER + Return` | Open the terminal (kitty) |
| `SUPER + D` | Open the app launcher |
| `SUPER + E` | Open the file manager (Thunar) |
| `SUPER + SHIFT + E` | Open the terminal file manager (yazi) |
| `SUPER + N` | Pick the neon color |
| `SUPER + Q` | Close the window (with no window open: power menu) |
| `SUPER + L` | Lock the screen |
| `SUPER + V` | Toggle floating |
| `SUPER + P` | Toggle pseudo-tiling |
| `SUPER + J` | Toggle the split direction |
| `SUPER + arrows` | Move focus |
| `SUPER + 1…0` | Go to workspace 1–10 |
| `SUPER + SHIFT + 1…0` | Move the window to workspace 1–10 |
| `SUPER + TAB` | Show or hide the scratchpad |
| `SUPER + SHIFT + TAB` | Move the window to the scratchpad |
| `SUPER + mouse wheel` | Switch workspace |
| `SUPER + left drag` | Move the window |
| `SUPER + right drag` | Resize the window |
| `SUPER + PRINT` | Screenshot of the whole screen |
| `SUPER + SHIFT + PRINT` | Screenshot of an area |
| 3-finger horizontal swipe | Switch workspace |

Screenshots are saved to a screenshots folder inside your pictures folder, named in the system language (`~/Pictures/Screenshots` in English, `~/Imagens/Capturas de tela` in Portuguese). The media, volume and brightness keys work as usual.

## Languages

The menus, the bar, the color wheel and the login screen follow the system language. The available languages are the 10 most spoken in the world:

| Language | Native name | Code |
| --- | --- | --- |
| English | English | `en_US` |
| Mandarin (simplified) | 中文（简体） | `zh_CN` |
| Hindi | हिन्दी | `hi_IN` |
| Spanish | Español | `es_ES` |
| Arabic | العربية | `ar_SA` |
| French | Français | `fr_FR` |
| Bengali | বাংলা | `bn_BD` |
| Portuguese | Português | `pt_BR` |
| Russian | Русский | `ru_RU` |
| Indonesian | Bahasa Indonesia | `id_ID` |

Other variants of a language use its translation (for example, `es_MX` uses `es_ES` and `pt_PT` uses `pt_BR`). Languages without a translation fall back to English.

## License

[MIT](LICENSE)
