# SketchyBar

[SketchyBar](https://github.com/FelixKratz/SketchyBar) replaces the macOS
menu bar with a scriptable status bar. Here it is a thin, transparent,
blurred bar that shows the active [AeroSpace](../aerospace/) workspace on each
monitor.

![SketchyBar](../screenshots/sketchybar.jpg)

Installed to `~/.config/sketchybar/`.

| File | Purpose |
|------|---------|
| `sketchybarrc` | Bar look, items and event subscriptions |
| `colors.sh` | Color variables (white / grey palette) |
| `plugins/*.sh` | One script per item. SketchyBar runs it on its timer or event |

## Bar

32px high, 6px below the top of every display. The bar background is fully
transparent with a 30px blur. Every item is a pill with a 2px grey outline
(`0xff6c7086`) and 13px corner radius. Text uses SF Pro, icons use Symbols
Nerd Font.

| Position | Item | Script | Updates |
|----------|------|--------|---------|
| left | Workspaces: one pill with `1`–`9` (focused one white) on a single monitor, one pill per monitor with its visible workspace on two | `aerospace.sh` | `aerospace_workspace_change`, `display_change`, wake, app switch |
| left | Focused app name | `front_app.sh` | `front_app_switched` event |
| left | Next Notion Calendar event (click opens the app) | `notion_calendar.sh` | every 30s |
| right | Clock (`Mon 10 Nov  13:05`) | `clock.sh` | every 10s |
| right | Battery % | `battery.sh` | every 2 min, wake, power change |
| right | Volume % | `volume.sh` | `volume_change` event |
| right | CPU % | `cpu.sh` | every 2s |
| right | Memory in use (GB) | `memory.sh` | every 2s |

Clicking a workspace switches to it. `space.sh` is included but not used in
`sketchybarrc`.

## How it talks to AeroSpace

`aerospace.toml` has:

```toml
exec-on-workspace-change = ['/bin/bash', '-c',
  'sketchybar --trigger aerospace_workspace_change FOCUSED_WORKSPACE=$AEROSPACE_FOCUSED_WORKSPACE'
]
```

`sketchybarrc` registers that custom event, and a hidden `aerospace` item
subscribes to it (plus `display_change`, `system_woke` and
`front_app_switched`). `plugins/aerospace.sh` counts monitors, then shows
either the `space.1`–`space.9` row or the `monitor.1` / `monitor.2` pills and
colors the focused workspace. After a monitor is plugged in or out it waits
1s so AeroSpace can finish moving workspaces. `sketchybar --update` at the end
of `sketchybarrc` runs every script once at startup.

## Install

```bash
brew install FelixKratz/formulae/sketchybar
brew install --cask font-sf-pro            # bar font
brew install --cask font-symbols-only-nerd-font   # icons
brew services start sketchybar
brew services restart sketchybar           # after editing
```

To hide the native menu bar: System Settings → Control Center →
*Automatically hide and show the menu bar* → **Always**.

The Notion Calendar item reads the app's menu bar title through System
Events, so SketchyBar needs **Accessibility** permission. Without Notion
Calendar the item shows "No events".
