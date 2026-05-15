#!/bin/bash

LOG="$HOME/.local/share/Nextcloud/Nextcloud_sync.log"

# 1. Check if running
if ! pgrep -x "nextcloud" > /dev/null; then
    echo '{"alt": "offline", "class": "offline", "tooltip": "Nextcloud is not running"}'
    exit 0
fi

# 2. Parse the very last line of the sync log
LAST_LINE=$(tail -n 1 "$LOG")

if [[ "$LAST_LINE" == *"started"* ]] || [[ "$LAST_LINE" == *"Propagation"* ]]; then
    echo '{"alt": "syncing", "class": "syncing", "tooltip": "Syncing files..."}'
else
    # 3. Check for errors in the last 10 lines only if we are "finished"
    # Looking for the error string found in your log
    if tail -n 10 "$LOG" | grep -q "error"; then
        echo '{"alt": "error", "class": "error", "tooltip": "Last sync had an error"}'
    else
        echo '{"alt": "synced", "class": "synced", "tooltip": "All files up to date"}'
    fi
fi