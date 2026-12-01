#!/usr/bin/env bash
set -e
TAG="bright-comet-golden-harbor"
LIB="ruined-spark.a"
URL="https://github.com/mutedbottlee/gaseouscrumb/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -pthread -O2 -std=c++17 -o app main.cpp "$LIB" && ./app
