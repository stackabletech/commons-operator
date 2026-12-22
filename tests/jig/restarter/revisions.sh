#!/bin/sh
# Runs inside test-0. Each argument is <directory under /config>=<expected revision>.
# Exits 1 naming every mount that holds another revision, on one line, so the step's error says it.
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
