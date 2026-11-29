#!/bin/bash

nohup copyq &

nm-applet &

# Only try to run if it isn't already running
if ! pgrep -x "udiskie" > /dev/null
then
udiskie &
fi

# https://github.com/Martchus/syncthingtray/issues/357#issuecomment-3148557080
nohup syncthingtray --single-instance &

# Mount all drives when starting up
udiskie-mount -a

# Only try to run if it isn't already running
if ! pgrep -x "xfce-polkit" > /dev/null
then
/usr/lib/xfce-polkit/xfce-polkit &
fi

# Run fix-mice.bash whenever a new pointer/mouse is connected
if ! pgrep -x "inputplug" > /dev/null
then
~/.cargo/bin/inputplug -c ~/bin/on-input-event.bash
fi
