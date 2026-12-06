#!/usr/bin/env bash
# Called by hypridle after 10 min idle. Sleeps only on battery; on AC the laptop never sleeps.
[[ "$(cat /sys/class/power_supply/ACAD/online 2>/dev/null)" == "1" ]] && exit 0
systemctl suspend
