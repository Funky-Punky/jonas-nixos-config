#!/bin/bash

if [[ $EUID -ne 0 ]]; then
   echo "This script must be run as root" 
   exit 1
fi
if [ $# -neq 1 ]; then
    echo "need one argument"
    exit 1
fi

# add git
sudo nano /etc/nixos/configuration.nix

# connect to network
nmtui

# install git
sudo nixos-rebuild switch

# clone config
git clone git@github.com:Funky-Punky/jonas-nixos-config.git

# insert hardware-config
sudo nixos-generate-config --show-hardware-config > /home/jonas/$1/

# add hardware-config to git
git add .

# install everything
sudo nixos-rebuild switch --flake /home/honas/jonas-nixos-config#$1

# generate ssh key
ssh-keygen