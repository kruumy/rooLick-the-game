#!/bin/bash
# Builds the game and plays scripts of data/scripts, all at once: ./play.sh vault moves
cd "$(dirname "$0")" || exit 1
mkdir -p out
out=$(blood build rooLickthegame.main 2>&1) || { echo "$out" | head -${LINES_OUT:-60}; exit 1; }
for s in "$@"; do ./rooLickthegame play "data/scripts/$s.track" "out/$s" "${SIZE:-1280x720}" > "out/$s.log" 2>&1 & done
wait
for s in "$@"; do echo "== $s"; cat "out/$s.log"; done
