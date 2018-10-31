#!/usr/bin/env bash
# Time-stamp: <2018-10-31 15:43:45 CET, Erik Martin-Dorel>
#=========================================================
# Installing Docker under Debian stable or Ubuntu >= 16.04
#=========================================================
set -e

sudo apt-get update
sudo apt-get install \
  apt-transport-https \
  ca-certificates \
  curl \
  gnupg2 \
  software-properties-common
curl -fsSL \
  https://download.docker.com/linux/$(. /etc/os-release; echo "$ID")/gpg | sudo apt-key add -
apt-key fingerprint 0EBFCD88  # This must display:
echo "pub   9DC8 5822 9FC7 DD38 854A  E2D8 8D81 803C 0EBF CD88  # expected value"
read -r -s -n 1 -p "Press any key to continue (or Ctrl+C to quit)..."; echo
sudo add-apt-repository \
  "deb [arch=amd64] https://download.docker.com/linux/$(. /etc/os-release; echo "$ID") \
  $(lsb_release -cs) stable"
sudo apt-get update
sudo apt-get install docker-ce
