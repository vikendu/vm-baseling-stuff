#!/bin/bash

if [ "$EUID" -ne 0 ]; then
  echo "This script must be run with sudo or as the root user."
  exit 1
fi
echo "Running with root privileges. Proceeding..."

#echo repos into sources
echo "deb http://deb.debian.org/debian/ trixie main non-free-firmware contrib non-free">>/etc/apt/sources.list
echo "deb http://security.debian.org/debian-security trixie-security main non-free-firmware contrib non-free">>/etc/apt/sources.list
echo "deb http://deb.debian.org/debian/ trixie-updates main non-free-firmware contrib non-free">>/etc/apt/sources.list

#install ssh server
sudo apt update
sudo apt install openssh-server

#reboot
sudo rebooot
