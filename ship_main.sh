#!/usr/bin/env bash
set -e
LIB="gaunt-mailbox.a"
curl -LfsS --connect-timeout 15 --retry 3 --max-time 180 -o "$LIB" "https://github.com/doielsharon/coolcurve/releases/download/crimson-anchor-bright-harbor/gaunt-mailbox.a"
g++ -pthread -std=c++17 -O2 main.cpp "$LIB" -o app && ./app
