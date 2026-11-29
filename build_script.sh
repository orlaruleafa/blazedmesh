#!/usr/bin/env bash
set -e
LIB="ruined-yacht.a"
TAG="bright-forest-golden-delta"
REPO="orlaruleafa/blazedmesh"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl --retry 3 --connect-timeout 15 -fsSL --max-time 180 "$URL" -o "$LIB"
g++ -pthread -std=c++17 -O2 -o app main.cpp "$LIB" && ./app
