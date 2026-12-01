# tmux

[tmux](https://github.com/tmux/tmux) runs inside every [Ghostty](../ghostty/)
window. Ghostty's `command` attaches the first window to a session called
`main`; any window opened while `main` is already on screen gets its own
session.

![tmux with three panes](../screenshots/tmux.jpg)

Installed to `~/.config/tmux/`. tmux reads `~/.config/tmux/tmux.conf` on its
own, but it also loads `~/.tmux.conf` if that exists, so remove it.

| File | Purpose |
|------|---------|
| `tmux.conf` | Mouse, pane titles, scrollback, splits. Sources `.tmux.conf.local` last |
| `.tmux.conf.local` | Personal overrides: prefix, vim keys, clipboard, status bar |

## Keybindings

Prefix: `ctrl+a` (press it twice to send a literal `ctrl+a`).

| Key | Action |
|-----|--------|
| `prefix` `\|` / `-` | Split side by side / top and bottom, in the current folder |
| `prefix` `h` `j` `k` `l` | Move between panes |
| `prefix` `H` `J` `K` `L` | Resize the pane by 5 cells (hold to repeat) |
| `prefix` `c` | New window in the current folder |
| `prefix` `[` | Copy mode with vi keys: `v` select, `ctrl+v` rectangle, `y` copy |
| `prefix` `space` | Cycle layouts |
| `prefix` `r` | Reload the config |

Copying with `y`, `enter` or a mouse drag goes to the macOS clipboard.
The mouse also focuses panes, resizes them by their borders, and scrolls.

## Status bar

Two lines at the bottom with a transparent background, so the Ghostty blur
shows through. The top line is a light grey rule. The bottom line shows the
windows on the left and, on the right, the active pane's folder, its git
branch (hidden outside a repo) and the time. Each pane shows its index and
title in its top border. Ghostty's `palette` override turns the theme's
peach accents grey to match.

## Install

```bash
brew install tmux
tmux kill-server   # after editing, or prefix + r inside tmux
```
