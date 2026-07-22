#!/usr/bin/env bash
set -e

pkg install termux-service
apt update
apt full-upgrade --autoremove

# PWD is /data/data/com.termux/files/home (Termux's home)
mkdir android-dns
cd android-dns

curl https://static.adguard.com/adguardhome/release/AdGuardHome_linux_arm64.tar.gz \
  -o AdGuardHome.tgz
tar -xvf AdGuardHome.tgz --strip-components=1
rm AdGuardHome.tgz
./AdGuardHome -s install
