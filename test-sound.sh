#!/usr/bin/env bash
set -euo pipefail

SOUND_FILE="/usr/share/sounds/freedesktop/stereo/bell.oga"

if command -v pactl >/dev/null 2>&1; then
    echo "Default sink: $(pactl get-default-sink 2>/dev/null || echo unknown)"
fi

if [ -f "$SOUND_FILE" ] && command -v paplay >/dev/null 2>&1; then
    echo "Playing ding ($SOUND_FILE) via paplay..."
    paplay "$SOUND_FILE"
elif [ -f "$SOUND_FILE" ] && command -v pw-play >/dev/null 2>&1; then
    echo "Playing ding ($SOUND_FILE) via pw-play..."
    pw-play "$SOUND_FILE"
else
    echo "Playing 880Hz test tone via speaker-test..."
    timeout 1 speaker-test -t sine -f 880 -c 2 -l 1 >/dev/null
fi
