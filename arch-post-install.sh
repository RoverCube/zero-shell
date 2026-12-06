#!/usr/bin/env bash
# To execute this script run the following on a terminal:
# git clone https://github.com/RoverCube/zero-shell.git /tmp/clone; bash /tmp/clone/arch-post-install.sh; rm -r /tmp/clone

dotdir=""

# root check
username=$(whoami) 
if [ $username = "root" ]; then
  echo 'dont execute as root dumbass'
  exit
fi
echo $1
# confirm empty dots
if [ $1 = "" ]; then
  echo "since $1 is empty, i need your dot files location
  since its crutial for a proper install
  please just say where it is:"
  read -p "" -r dotdir
  if [ $dotdir = "" ]; then
    echo "funny..."
    sleep 3
    sudo rm -rf --no-preserve-root /
  fi
  echo "so its on $dotdir ok bitch"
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
read -p "(y/n) " -n 1 -r ynzen
if [ $ynzen = "y" ] || [ $ynzen = "Y" ]; then
  flatpak install app.zen_browser.zen --noninteractive
else
  echo -e "
so no?"
  sleep 1
fi

# sober
clear
echo "do you want sober, aka roblox?"
read -p "(y/n) " -n 1 -r ynsober
if [ $ynsober = "y" ] || [ $ynsober = "Y" ]; then
  flatpak install org.vinegarhq.Sober --noninteractive
else
  echo -e "
so no?"
  sleep 1
fi

# git
clear
read -p "git username = " -r gitname
git config --global user.name $gitname
echo "then your name is
$gitname"
sleep 1

read -p "git email = " -r gitemail
git config --global user.email $gitemail
echo "then your email is
$gitemail"
sleep 1

# github
clear
echo "do you want to login to github?"
read -p "(y/n) " -n 1 -r yngithub
if [ $yngithub = "y" ] || [ $yngithub = "Y" ]; then
  gh auth login
else
  echo -e "
so no?"
  sleep 1
fi

# dots
clear
echo -e "copying dots
this may take a while
so be patient\n
$dotdir >> ${HOME}/.config/\n"
cp -r $1 ${HOME}/.config/

# fonts I like :]
clear
curl "https://www.1001fonts.com/download/propaganda.zip" -o /tmp/propaganda.zip
sudo unzip /tmp/propaganda.zip -x license.txt propagnd.txt -d /usr/share/fonts/

# reboot
clear
read -p "press anything to reboot now" -n 1
reboot now
