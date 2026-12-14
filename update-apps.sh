#!/bin/bash
cd ~/dotfiles
dnf repoquery --userinstalled --qf '%{name}' | sort -u > my-apps.txt
flatpak list --app --columns=application > my-flatpaks.txt
git add .
git commit -m "Update app lists $(date +%Y-%m-%d)"
git push
