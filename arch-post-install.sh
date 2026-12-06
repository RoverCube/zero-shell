#!/usr/bin/env bash
# To execute this script run either of the two:
# + bash <(curl -sL https://raw.githubusercontent.com/RoverCube/zero-shell/refs/heads/main/arch-post-install.sh)
# + bash <(wget -nv -O - https://raw.githubusercontent.com/RoverCube/zero-shell/refs/heads/main/arch-post-install.sh)

# root check
username=$(whoami) 
if [ $username = "root" ]; then
  echo 'dont execute as root dumbass'
  exit
fi

# confirm dot files location
clear
echo "is '$1' the correct directory?
noting that it whill endup at:
  + /home/$username/.config/"
read -p "(y/n) " -r yndir
if [ $yndir = "y" ]; then
  flatpak install org.vinegarhq.Sober --noninteractive
else
  echo "so no?"
  sleep 1
fi


# pacman conf
clear
echo '[multilib]
Include = /etc/pacman.d/mirrorlist' >> /etc/pacman.conf

# packages
pacman -Syu ntfs-3g ntfsprogs quickshell nwg-look kvantum git flatpak rofi awww kwrite ark kio-admin polkit hyprpolkitagent github-cli bazaar lazygit obs-studio steam fastfetch mpv unzip --noconfirm;

# zen browser
clear
echo "do you want zen browser?"
read -p "(y/n) " -r ynzen
if [ $ynzen = "y" ]; then
  flatpak install app.zen_browser.zen --noninteractive
else
  echo "so no?"
  sleep 1
fi

# sober
clear
echo "do you want sober, aka roblox?"
read -p "(y/n) " -r ynsober
if [ $ynsober = "y" ]; then
  flatpak install org.vinegarhq.Sober --noninteractive
else
  echo "so no?"
  sleep 1
fi

# git
clear
read -p "git username = " -r gitname
git config --global user.name $gitname
echo $gitname
read -p "git email = " -r gitemail
git config --global user.email $gitemail
echo $gitemail
sleep 1
clear
echo "github login"
# gh auth login

# dots
clear
echo copying dots from $1 to ${HOME}/.config/
# read -p "dot files path (.config) " -r dotlocation
cp -r $1 ${HOME}/.config/

# fonts I like :]
clear
curl "https://www.1001fonts.com/download/propaganda.zip" -o /tmp/propaganda.zip
unzip /tmp/propaganda.zip -x license.txt propagnd.txt -d /usr/share/fonts/

# reboot
read -p "press anything to reboot now" -n 1
reboot now
