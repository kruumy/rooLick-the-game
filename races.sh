#!/bin/bash
# The bot plays all races, and tells how long it took, or how far it got: ./races.sh
cd "$(dirname "$0")" || exit 1
LINES_OUT=80 ./play.sh race_meadow race_slide race_grove race_skyline > out/races.log 2>&1
awk -F'\t' '/^==|expect|ok:|error|rejected|-->/{print} NF>7&&$8!=was{was=$8; if(was!=-1)n=was; print "  gate " was " at " $9 " s"}' out/races.log
