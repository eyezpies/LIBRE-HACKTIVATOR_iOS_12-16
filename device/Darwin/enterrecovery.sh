#!/usr/bin/env bash
# i3T4AN (Ethan Blair) — project maintainer
# Project: LIBRE-HACKTIVATOR_iOS_12-16
# File: device/Darwin/enterrecovery.sh
# First tracked: 2026-03-13


cd "$(dirname "$0")"

os=$(uname)
dir="$(pwd)/binaries/$os"

deviceUDID = null
outputConsole = null

echo 'MiniKick working...'
echo $("$dir"/ideviceinfo | grep "$2: " | sed "s/$2: //")

killall iproxy

idevicepair pair

ideviceinfo > outputConsole

grabbedUDIDinfo=$(grep 'UniqueDeviceID:' outputConsole)

fixedUDID=${grabbedUDIDinfo/UniqueDeviceID: /}

echo 'Great success!'
echo 'Detected UDID: '$fixedUDID

./ideviceenterrecovery $fixedUDID
