#!/bin/bash
sudo dnf install $(cat my-apps.txt)
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak install $(cat my-flatpaks.txt)
