#!/bin/bash

killall -q feh
BG=$(find ~/Pictures/Wallpapers/ -type f | shuf -n 1)
feh --bg-scale --zoom fill $BG
