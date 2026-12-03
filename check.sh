#!/bin/sh
set -eu
test -s presets.txt
grep -q . presets.txt
# page-22td-51345f
