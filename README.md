# Hyper Ember for Omarchy

Hot orange and red over flat black, with three moving backgrounds. One of the ten Hyper themes.

![Hyper Ember on an Omarchy desktop](preview.png)

## Install

```bash
omarchy theme install https://github.com/krzemienski/omarchy-hyper-ember-theme
```

It switches to the theme at once. `omarchy theme bg next` shows the next background.

## The backgrounds

| ![magma flow](media/01-magma-flow.webp) | ![heat pulse](media/02-heat-pulse.webp) | ![forge sparks](media/03-forge-sparks.webp) |
|---|---|---|
| **Magma flow.** A slow crust of black plates with molten orange and red seams that open and close. | **Heat pulse.** Thin heat rings spreading from a low point past the corner, orange fading to red, over a coal glow. | **Forge sparks.** Sparks thrown up in long arcs from below the screen, white-hot to orange to red. |

Each is a 4K loop of 20 seconds, 24 frames a second, with no visible seam. The video stops while a window is full screen; the first frame is also there as a still picture.

## Colours

| | |
|---|---|
| Background | `#000000` |
| Text | `#FFF4EC` |
| Main colour | `#FF6A1A` |
| Second colour | `#FF2E4D` |

Every text colour has a contrast of at least 4.5:1 on the background.

## Extras: Claude Code, Oh My Pi and Ghostty

Omarchy colours its own apps. These files are for using the theme elsewhere, or for keeping it in one app when you change Omarchy's theme. Omarchy keeps the whole repository in `~/.config/omarchy/themes/hyper-ember` when you install it with the address above; if you installed it by name, clone the repository to get them.

```bash
cd ~/.config/omarchy/themes/hyper-ember/extras

# Claude Code: then choose it with /theme
mkdir -p ~/.claude/themes && cp claude/hyper-ember.json ~/.claude/themes/

# Oh My Pi
mkdir -p ~/.omp/agent/themes && cp omp/hyper-ember.json ~/.omp/agent/themes/
omp config set theme.dark hyper-ember

# Ghostty, with a dim moving glow behind the text: then put "theme = hyper-ember" in ~/.config/ghostty/config
mkdir -p ~/.config/ghostty/themes ~/.config/ghostty/shaders
cp ghostty/hyper-ember ~/.config/ghostty/themes/ && cp ghostty/hyper-ember.glsl ~/.config/ghostty/shaders/
```

For Ghostty without the glow, leave out the last line of the theme file (`custom-shader`).

## License

MIT, see [LICENSE](LICENSE). The backgrounds are drawn by code written for these themes; no photographs or artwork of others are in them.
