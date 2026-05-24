#!/bin/bash
MAX_LEN=20
SCROLL_POS=0
FRAME=0

GREEN=$(grep 'base0B' ~/.config/waybar/colors.css | grep -oP '#[0-9a-fA-F]+')
SYMBOL="<span color='${GREEN}'>󰓇</span>"

FRAMES=("⣿⣀⣶" "⣶⣤⣤" "⣤⣶⣀" "⣀⣿⣤" "⣤⣶⣶" "⣶⣤⣿" "⣿⣀⣶" "⣿⣤⣤" "⣶⣶⣀" "⣤⣿⣤" "⣀⣤⣶" "⣤⣀⣿")
FRAME_COUNT=${#FRAMES[@]}

while true; do
    STATUS=$(playerctl status --player=spotify 2>/dev/null)

    if [[ "$STATUS" != "Playing" && "$STATUS" != "Paused" ]]; then
        echo ""
        SCROLL_POS=0
        FRAME=0
        sleep 5
        continue
    fi

    TEXT=$(playerctl metadata --player=spotify --format '{{artist}} - {{title}}' 2>/dev/null)

    if [[ -z "$TEXT" ]]; then
        echo ""
        SCROLL_POS=0
        FRAME=0
        sleep 5
        continue
    fi

    LEN=${#TEXT}

    if [[ "$STATUS" == "Paused" ]]; then
        if [[ $LEN -le $MAX_LEN ]]; then
            echo "${SYMBOL}  ⣀⣀⣀  $TEXT"
        else
            echo "${SYMBOL}  ⣀⣀⣀  ${TEXT:0:$MAX_LEN}"
        fi
        SCROLL_POS=0
        FRAME=0
        sleep 2
        continue
    fi

    ANIM="<span color='${GREEN}'>${FRAMES[$FRAME]}</span>"
    FRAME=$(( (FRAME + 1) % FRAME_COUNT ))

    if [[ $LEN -le $MAX_LEN ]]; then
        echo "${SYMBOL}  ${ANIM}  $TEXT"
    else
        echo "${SYMBOL}  ${ANIM}  ${TEXT:$SCROLL_POS:$MAX_LEN}"
        SCROLL_POS=$(( (SCROLL_POS + 1) % (LEN - MAX_LEN + 1) ))
    fi

    sleep 0.5
done
