#!/usr/bin/env bash

###############################################
# Dreamcast save game cloud sync script example
###############################################

local_save_path="${HOME}/.var/app/org.libretro.RetroArch/config/retroarch/system/dc"
remote_save_path="/games/steamos/libretro/dc/saves/"
config="${HOME}/bin/rclone.conf"

OUTPUT=$(${HOME}/bin/rclone copy -P -L --no-check-certificate ${local_save_path} dropbox:${remote_save_path} --config=${config})
zenity --info --title "Cloud Upload Save" --text="${OUTPUT}" --auto-scroll --height 300 --width 450 2>/dev/null
