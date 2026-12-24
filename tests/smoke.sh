#!/usr/bin/env sh
set -eu
make -s build
test -x "./wenv"
echo "PASS: wenv builds and is executable"
