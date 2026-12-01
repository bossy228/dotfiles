#! /bin/sh

sleep 1

xset b off
xset s off -dpms

sleep 2
setxkbmap -layout us,ru -option grp:caps_toggle
xsetroot -cursor_name left_ptr
picom --backend glx --vsync -b
