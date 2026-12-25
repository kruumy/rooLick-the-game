#!/bin/bash
# The bot plays all races, and tells how far it got: ./races.sh
cd "$(dirname "$0")" || exit 1
LINES_OUT=80 ./play.sh race_meadow race_slide race_grove race_skyline > out/races.log 2>&1
awk -F'\t' '/^==/{if(last)print last; print; n=0; was=-2} NF>7{ if($8!=was){print; was=$8}; last=$0 } /error|rejected|-->/{print} END{print last}' out/races.log
