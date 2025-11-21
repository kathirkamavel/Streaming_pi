#!/bin/bash
URL="http://192.168.0.186/egmore/rpi.html"

# Wait until the server responds
until curl -s --head --request GET $URL | grep "200 OK" > /dev/null; do
  echo "Waiting for server..."
  sleep 1
done

# Kill any existing Chromium processes
pkill -f chromium

# Launch Chromium in kiosk mode
# Launch Chromium in kiosk mode
exec chromium-browser \
  --noerrdialogs \
  --disable-infobars \
  --disable-session-crashed-bubble \
  --disable-features=TranslateUI \
  --autoplay-policy=no-user-gesture-required \
  --kiosk "$URL"