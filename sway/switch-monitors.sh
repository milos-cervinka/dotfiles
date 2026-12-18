#!/bin/sh
if swaymsg -t get_outputs | grep -q "34M2C3500L"; then
  swaymsg output eDP-1 disable
else
  swaymsg output eDP-1 enable
fi
