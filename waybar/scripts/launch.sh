#!/usr/bin/env bash

# Terminate already running Waybar instances
killall -q waybar

# Wait until all processes have cleanly shut down
while pgrep -x waybar >/dev/null; do sleep 0.2; done

# Launch Waybar
waybar & disown
