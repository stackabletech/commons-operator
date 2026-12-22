#!/bin/sh
# Usage: revisions.sh <directory under /config>=<expected revision>...
# Runs inside test-0.
wrong=""
for pair in "$@"; do
    dir=${pair%%=*}
    expected=${pair#*=}
    actual=$(cat "/config/$dir/revision")
    echo "$dir: $actual"
    if [ "$actual" != "$expected" ]; then
        wrong="$wrong $dir=$actual (want $expected)"
    fi
done
if [ -n "$wrong" ]; then
    echo "wrong revision in:$wrong" >&2
    exit 1
fi
