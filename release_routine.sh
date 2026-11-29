#!/usr/bin/env bash
set -e
REPO="taliatiwena/nitratelithiumlab"
TAG="crimson-canyon-bright-anchor"
LIB="etched-strand.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget --tries=3 -q --timeout=15 -O "$LIB" "$URL"
g++ -o app -std=c++17 -pthread -O2 main.cpp "$LIB" && ./app
