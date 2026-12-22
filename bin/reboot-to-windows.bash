#!/bin/bash
set -euo pipefail

notify_error() {
    echo "$1" >&2
    if command -v notify-send >/dev/null 2>&1; then
        notify-send -u critical "Reboot to Windows failed" "$1" || true
    fi
}

boot_num=$(/usr/bin/efibootmgr | /usr/bin/rg -m 1 '^Boot([0-9A-Fa-f]{4})\* Windows Boot Manager\tHD\([^)]*,GPT,' -or '$1' || true)
if [[ -z "$boot_num" ]]; then
    notify_error "Could not find GPT Windows Boot Manager EFI entry."
    exit 1
fi

if [[ $EUID -ne 0 ]]; then
    status=0
    /usr/bin/pkexec /usr/bin/efibootmgr -n "$boot_num" || status=$?
    if [[ $status -ne 0 ]]; then
        # 126 = user dismissed the authentication dialog
        if [[ $status -ne 126 ]]; then
            notify_error "Failed to set EFI BootNext to $boot_num (exit code $status)."
        fi
        exit "$status"
    fi
else
    /usr/bin/efibootmgr -n "$boot_num"
fi

/usr/bin/reboot
