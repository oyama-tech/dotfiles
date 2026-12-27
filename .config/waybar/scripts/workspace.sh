#!/bin/bash

WS="$1"
ACTIVE=$(hyprctl activeworkspace | awk '/workspace ID/ {print $3}')

if [ "$WS" = "$ACTIVE" ]; then
    echo "[$WS]"
else
    echo "$WS"
fi
