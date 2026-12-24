# Start the Dinder OS desktop after automatic login on the first screen
if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
  exec startx /usr/local/bin/dinder-session
fi
