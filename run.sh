#!/bin/sh
# Compile and start the portal.   Usage: ./run.sh [--reset]
set -e
mkdir -p out
javac -encoding UTF-8 -d out $(find src -name '*.java')
java -cp out portal.Main "$@"
