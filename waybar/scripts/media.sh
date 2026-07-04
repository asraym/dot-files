#!/usr/bin/env bash 

STATUS=$(playerctl status 2>/dev/null)

[[ "$STATUS" != "Playing" ]] && exit 0

ARTIST=$(playerctl metadata artist)
TITLE=$(playerctl metadata title)

TEXT="$ARTIST — $TITLE"

MAX=45

if [ ${#TEXT} -gt $MAX ]; then
    TEXT="${TEXT:0:$((MAX-3))}..."
fi

echo "󰎈 $TEXT"
