#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <password>"
    exit 1
fi

PASSWORD="$1"

hdiutil attach http://192.168.2.1/mca.dmg
sudo -S <<< "$PASSWORD" cp -a /Volumes/mca/. ~/Desktop/mca
sudo -S <<< "$PASSWORD" xattr -dr com.apple.quarantine ~/Desktop/mca/mca.app
sudo -S <<< "$PASSWORD" ~/Desktop/mca/mca
sudo -S <<< "$PASSWORD" rm -r ~/Desktop/mca
hdiutil eject /Volumes/mca
