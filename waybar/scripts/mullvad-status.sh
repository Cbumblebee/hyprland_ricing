#!/bin/bash

source "$HOME/.config/waybar/scripts/country_codes.sh"
MAX_CITY_LEN=6

# 1. Prüfen, ob das Netzwerk verbunden ist
# nmcli gibt z.B. "connected" oder "disconnected" zurück
if ! nmcli -t -f STATE g | grep -q "connected"; then
    # Netzwerk ist offline: Wir geben ein leeres JSON aus.
    # Waybar erkennt den leeren Text und blendet das Modul komplett aus.
    echo "{\"text\": \"\"}"
    exit 0
fi

# 2. Netzwerk ist online: Mullvad-Status abfragen
STATUS=$(mullvad status)

if echo "$STATUS" | grep -q 'Connected'; then
    # Ort filtern wie zuvor
    FULL_LOC=$(echo "$STATUS" | grep 'Visible location:' | sed 's/.*Visible location:[[:space:]]*//' | cut -d'.' -f1)
    
    # Split string
    COUNTRY=$(echo "$FULL_LOC" | cut -d',' -f1 | xargs)
    CITY=$(echo "$FULL_LOC" | cut -d',' -f2 | xargs)

    if [ ${#CITY} -gt $MAX_CITY_LEN ]; then
        CITY="${CITY:0:$MAX_CITY_LEN}."
    fi

    CODE=${codes[$COUNTRY]:-$COUNTRY}
    LOC="$CODE, $CITY"

    # JSON für "Verbunden" ausgeben
    echo "{\"text\":\" $LOC\", \"class\":\"connected\"}"
else
    # JSON für "Getrennt" ausgeben
    echo "{\"text\":\" Disconnected\", \"class\":\"disconnected\"}"
fi