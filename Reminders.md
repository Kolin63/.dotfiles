# Reminders
For obscure Linux things that I will forget.

## Audio
Make sure pulseaudio and pavucontrol are installed. In pavucontrol, unmute the
output device. See [this StackOverflow
answer](https://askubuntu.com/questions/14077/) for more information.

## Mounting Drives
To find the name of the drive, use `lsblk`. The name will be something like sdb
or sdb1 or sdc. Run `sudo mount /dev/sdb /mnt/directory -m` to mount it to a
directory. The -m means make a new directory if it doesn't already exist.

To unmount, use `sudo umount /mnt/directory`

## Wifi or Ethernet
Use `nmtui`. One problem I had was when I setup Wifi using the Ubuntu
installation tool, and then Network Manager wouldn't discover any Wifi
networks. What you have to do is edit `/etc/netplan/someyamlfile` and add the
renderer line:
```yaml
network:
  version: 2
  renderer: NetworkManager
  ...
```
then `sudo netplan generate` and `sudo netplan apply` then `sudo systemctl
restart NetworkManager`.

## Slow Boot Times
If it's from the network manager, do this:
```bash
sudo systemctl disable --now systemd-networkd-wait-online.service
sudo systemctl mask systemd-networkd-wait-online.service
sudo systemctl disable --now systemd-networkd.service systemd-networkd.socket
sudo netplan generate
sudo netplan apply
```
Then reboot.

## View Disk Usage
Use `df -h` for total disk usage. Use `du -sh <dir>` for directory size.

## Enable GPU Acceleration
[here](https://www.tech2geek.net/how-to-enable-gpu-acceleration-on-linux-nvidia-
amd-support/), or just do this
```bash
# sudo apt install nvidia-driver-550 # for nvidia
# sudo apt install amdgpu # for amd
sudo apt install vainfo vdpauinfo
glxinfo | grep render
# should see OpenGL renderer string: NVIDIA GeForce...
```

## Emojis
```bash
sudo apt install fonts-noto-color-emoji
```
and restart the program.

## Reverse Scroll
Find the id of your mouse or trackpad with `xinput list`. Next, run `xinput
list-props <id>` and look for something like Reverse Scroll or Natural Scroll,
and note the number next to it (something like 308). Finally, run `xinput
set-prop <mouse id> <reverse scroll id> <value>`. Value will probably be 1.

## Flashing an ISO
Plug in the drive, then run `lsblk` to find the name. It will be something like
`/dev/sdb`. Download the iso file. Then, run
```bash
sudo dd bs=4M if=/path/to/file.iso of=/dev/sdX status=progress oflag=sync
```

## Wake on LAN
```bash
nmcli connection show # find the connection name for ethernet
sudo nmcli connection modify "<CONNECTION_NAME>" 802-3-ethernet.wake-on-lan magic
sudo nmcli connection up "<CONNECTION_NAME>" # re-apply connection
```

## Compiling a C++ Project to a Library
I had to do this with the Extism CPP SDK because they only had CMake
instructions but I HATE CMake (not that much but I don't love it).
```bash
g++ -std=c++23 -Iinclude -c src/*.cpp
#                        ^^
#                this does the magic

# then a bunch of .o object files will be made
# so we use the ar command to make it to .a
ar rcs libextismcpp.a *.o
#      ^^^^^^^^^^^^
#      what you want to call it
```

## Compiling C to Shared Object
```bash
gcc main.c -shared -o main.so
```

## Format a drive
```bash
sudo mkfs -t ext4 /dev/xyz
```

## BIOS Doesn't show boot option
First, make sure in your BIOS settings that you boot from UEFI devices and not
legacy devices. If that doesn't work, do this to make sure Grub is properly
installed:
```bash
# use the proper drive partition
mount /dev/nvme0n1p1 /boot/efi

grub-install --target=x86_64-efi \
  --efi-directory=/boot/efi \
  --bootloader-id=GRUB

# regen config
grub-mkconfig -o /boot/grub/grub.cfg

# check uefi entries
# should see something like: Boot0003* GRUB
efibootmgr
```

## Wrong Screen Resolution
If `uname -r` contains arch:
```bash
sudo pacman -S linux-headers
```

If it contains lts:
```bash
sudo pacman -S linux-lts-headers
```

And then:
```bash
sudo pacman -S nvidia nvidia-utils nvidia-settings
```

## Wrong Screen Resolution on DWM
It might be a problem with an incorrect DPI. Run this to see what DPI it thinks
you have:
```bash
xdpyinfo | grep resolution
```
and use a DPI detector website to check what it should be.

Edit `~/.Xresources` and add:
```
Xft.dpi: 96
Xft.antialias: true
Xft.hinting: true
Xft.hintstyle: hintslight
```
Then run
```bash
xrdb -merge ~/.Xresources
```
and restart DWM.

## Wrong Timezone
```bash
sudo ln -sf /usr/share/zoneinfo/America/New_York /etc/localtime
sudo hwclock --systohc

# Verify:
timedatectl
```

## RC Local, rc-local
[forum](https://superuser.com/questions/278396/systemd-does-not-run-etc-rc-local
).

Arch might not have included the service unit file necessary to run rc.local.

Just create a file `/etc/systemd/system/rc-local.service` with the following
contents (copied verbatim from my Fedora systemd system):

```
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2 of the License, or
#  (at your option) any later version.

[Unit]
Description=/etc/rc.local Compatibility
ConditionPathExists=/etc/rc.local

[Service]
Type=forking
ExecStart=/etc/rc.local start
TimeoutSec=0
StandardOutput=tty
RemainAfterExit=yes
SysVStartPriority=99

[Install]
WantedBy=sysinit.target
```

Don't forget to make rc.local executable

Then, just run `systemctl enable rc-local.service` as root to enable it. You can
also test it/run it now by running `systemctl start rc-local.service`.

## AUR Maintaining
Update checksums:
```bash
makepkg -g
```

Update .SRCINFO:
```bash
makepkg --printsrcinfo > .SRCINFO
```

License
- Have a LICENSE file in the sources root with exactly this content
  ```
  https://gitlab.archlinux.org/archlinux/devtools/-/blob/master/data/LICENSE?ref_type=heads.
  ```
  This is Arch Linux's 0BSD license for packages.
- Have a REUSE.toml in the sources root. You can use `pkgctl license setup` to
  generate a reasonable config to get you started.
- Make sure to run `pkgctl license check` and that it returns no errors.

Checking
- Use namcap to check PKGBUILDs for common packaging mistakes.
- Use shellcheck to check PKGBUILDs for common scripting mistakes.
```bash
shellcheck --shell=bash --exclude=SC2034,SC2154,SC2164 PKGBUILD
```
