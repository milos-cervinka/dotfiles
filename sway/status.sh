#!/bin/sh

battery_status=$(cat /sys/class/power_supply/BAT*/capacity)
date_time=$(date +"%T %Y-%m-%d")

echo "$battery_status% | $date_time"
