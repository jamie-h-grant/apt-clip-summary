#!/usr/bin/env sh
set -eu
cap="${MAX_LINES:-50}"
(pbpaste 2>/dev/null || xclip -o -selection clipboard) |
  awk -F'/' -v cap="$cap" '
    NR > cap { exit 0 }
    /upgradable/ { printf "%s %s\n", $1, $2 }
  '