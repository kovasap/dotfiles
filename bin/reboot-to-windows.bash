#!/bin/bash 

boot_num=$(/usr/bin/efibootmgr | rg "Boot(\d+)\* Windows Boot Manager" -or '$1')
/usr/bin/efibootmgr -n $boot_num
reboot
