#!/bin/bash

# Aktuellen Status abfragen
STATUS=$(mullvad status)

# Prüfen, ob verbunden
if echo "$STATUS" | grep -q "Connected"; then
    LOCATION=$(echo "$STATUS" | grep 'Visible location:' | sed 's/.*Visible location:[[:space:]]*//' | cut -d'.' -f1)
    TITLE="Mullvad: $LOCATION"
    OPTIONS="Disconnect\nReconnect"
else
    TITLE="Mullvad: Disconnected"
    OPTIONS="Connect"
fi

# Wofi-Menü anzeigen und Auswahl speichern
# (Passe die Wofi-Parameter an dein System an, z.B. Höhe/Breite)
CHOICE=$(echo -e "$OPTIONS" | wofi --show dmenu --prompt "$TITLE" --width 300 --height 150 --location 3 --xoffset -10 --yoffset 40)

# Aktion ausführen basierend auf Auswahl
case "$CHOICE" in
    "Connect")
        mullvad connect
        ;;
    "Disconnect")
        mullvad disconnect
        ;;
    "Reconnect")
        mullvad disconnect
        sleep 1
        mullvad connect
        ;;
esac