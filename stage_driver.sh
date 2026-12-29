#!/usr/bin/env bash
set -e
REPO="fecvesxia/cardamombottleio"
TAG="frosty-delta-hidden-badger"
LIB="barren-portal.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "$URL"
g++ -o app -O2 -std=c++17 -pthread main.cpp calm_summit.cpp "$LIB" && ./app
