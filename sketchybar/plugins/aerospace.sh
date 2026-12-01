#!/bin/bash
# Draws workspaces depending on how many monitors AeroSpace sees:
#   1 monitor  -> space.1..9 row (focused = white, rest = grey)
#   2 monitors -> monitor.1 / monitor.2 boxes with each monitor's visible workspace

source "$HOME/.config/sketchybar/colors.sh"

# ponytail: fixed 1s wait so AeroSpace finishes re-mapping workspaces after a plug/unplug
[ "$SENDER" = "display_change" ] && sleep 1

FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"
MONITORS=$(aerospace list-monitors --count)

color() { [ "$1" = "$FOCUSED" ] && echo "$WHITE" || echo "$GREY"; }

args=()
if [ "$MONITORS" -gt 1 ]; then
  args+=(--set spaces drawing=off)
  for i in 1 2 3 4 5 6 7 8 9; do args+=(--set space.$i drawing=off); done
  # ponytail: two boxes max, add monitor.3 in sketchybarrc if a third screen shows up
  for m in 1 2; do
    WS=$(aerospace list-workspaces --monitor $m --visible)
    args+=(--set monitor.$m drawing=on label="$WS" label.color="$(color "$WS")" \
           click_script="aerospace workspace $WS")
  done
else
  args+=(--set spaces drawing=on --set monitor.1 drawing=off --set monitor.2 drawing=off)
  for i in 1 2 3 4 5 6 7 8 9; do
    args+=(--set space.$i drawing=on label.color="$(color $i)")
  done
fi

sketchybar "${args[@]}"
