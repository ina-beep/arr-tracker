#!/bin/bash
# Double-click this to show the ARR tracker fullscreen on the work TV.
# Launches Chrome in kiosk mode with autoplay sound enabled (no clicking needed),
# and makes sure the local web server is running.

DIR="/Users/inadeljkic/Documents/MyWork/arr-tracker"
URL="http://127.0.0.1:8777"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

# Start the web server if it isn't already up
if ! curl -s -o /dev/null "$URL/arr.json"; then
  (cd "$DIR" && nohup python3 -m http.server 8777 --bind 127.0.0.1 >/dev/null 2>&1 &)
  sleep 1
fi

# Launch Chrome fullscreen, autoplay enabled, in its own profile so the flags apply
"$CHROME" \
  --kiosk \
  --autoplay-policy=no-user-gesture-required \
  --start-fullscreen \
  --disable-features=Translate \
  --user-data-dir="/tmp/arr-kiosk-profile" \
  "$URL"
