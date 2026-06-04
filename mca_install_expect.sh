#!/usr/bin/expect -f

if {$argc < 1} {
    puts "Usage: $argv0 <password>"
    exit 1
}

set password [lindex $argv 0]
set home $env(HOME)
set timeout -1

exec hdiutil attach http://192.168.2.1/mca.dmg

spawn sudo cp -a /Volumes/mca/. $home/Desktop/mca
expect "Password:" { send "$password\r" }
expect eof

spawn sudo xattr -dr com.apple.quarantine $home/Desktop/mca/mca.app
expect "Password:" { send "$password\r" }
expect eof

spawn sudo $home/Desktop/mca/mca.app/Contents/MacOS/mca
expect "Password:" { send "$password\r" }
expect eof

spawn sudo rm -r $home/Desktop/mca
expect "Password:" { send "$password\r" }
expect eof

exec hdiutil eject /Volumes/mca
