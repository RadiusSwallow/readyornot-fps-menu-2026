#!/bin/sh
set -eu
while IFS= read -r line; do
  printf '%s\n' "$line"
done < presets.txt
# page-22td-51345f
