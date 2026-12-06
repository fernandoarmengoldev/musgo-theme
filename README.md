# Musgo

> *Musgo* — Spanish for moss.

![Musgo in a terminal](assets/preview.svg)

A calm, dark terminal colour scheme in mountain and forest tones: a background like
damp forest soil, muted moss and pine greens, bark and soil browns, dry-grass ochre,
clay red and a quiet glacier-lake blue. Earthy and low-glare, tuned to stay readable
during long sessions.

It ships themes for **foot**, **kitty**, **alacritty**, **btop** and **fastfetch**, a
**starship** prompt that only uses ANSI colours (so it follows Musgo or any other
theme), and a **zsh** snippet for keeping Musgo when you log in over SSH.

## Palette

![Musgo palette](assets/palette.svg)

| Role | Normal | Bright |
|---|---|---|
| Background | `#1a1914` | |
| Foreground | `#d6d3c4` | |
| 0 black — soil | `#2a2a22` | `#575447` |
| 1 red — clay | `#bb6c60` | `#c28b82` |
| 2 green — moss | `#849a6a` | `#98a785` |
| 3 yellow — ochre | `#b89a62` | `#bfaa83` |
| 4 blue — lake | `#74909a` | `#8ea2a9` |
| 5 magenta — bark | `#a69485` | `#b5a99f` |
| 6 cyan — pine | `#6a978a` | `#85a59c` |
| 7 white — lichen | `#c4c2b4` | `#ece9de` |
| Selection / cursor | `#3d4632` | `#98a785` |

Muted greens and earthy browns lead, with lake blue to rest the eye; red is a soft clay so
errors stand out without breaking the calm. Every foreground colour (except the intentionally dim grey used
for hints) reaches at least 4.5:1 against the background.

## Installation

**foot**
```sh
mkdir -p ~/.config/foot/themes && cp foot/musgo.ini ~/.config/foot/themes/musgo
# in ~/.config/foot/foot.ini, [main] section:
#   include=~/.config/foot/themes/musgo
```

**kitty**
```sh
cp kitty/musgo.conf ~/.config/kitty/musgo.conf
echo 'include musgo.conf' >> ~/.config/kitty/kitty.conf
```

**alacritty**
```sh
cp alacritty/musgo.toml ~/.config/alacritty/musgo.toml
# in ~/.config/alacritty/alacritty.toml:
#   [general]
#   import = ["~/.config/alacritty/musgo.toml"]
```

**btop**
```sh
mkdir -p ~/.config/btop/themes && cp btop/musgo.theme ~/.config/btop/themes/
# in ~/.config/btop/btop.conf:  color_theme = "musgo"
```

**fastfetch**
```sh
mkdir -p ~/.config/fastfetch/themes && cp fastfetch/musgo.jsonc ~/.config/fastfetch/themes/
fastfetch -c ~/.config/fastfetch/themes/musgo.jsonc
```

**starship** (requires a [Nerd Font](https://www.nerdfonts.com/))
```sh
cp starship/starship.toml ~/.config/starship.toml
```

**SSH** — copy the contents of `zsh/musgo-ssh.zsh` into the server's `~/.zshrc`.
Your local terminal must accept OSC 4/10/11 escape sequences (foot, kitty, alacritty,
WezTerm, GNOME Terminal and Konsole do). It is not applied inside tmux.

## See also

- [Tinto](https://github.com/fernandoarmengoldev/tinto-theme) — red wine tones
- [Miel](https://github.com/fernandoarmengoldev/miel-theme) — honey and amber tones

## License

[MIT](LICENSE)
