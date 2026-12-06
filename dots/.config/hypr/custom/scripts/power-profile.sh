#!/usr/bin/env bash
# AC -> performance, battery -> power-saver. Re-applies whenever the power state changes.
apply() {
    if [[ "$(cat /sys/class/power_supply/ACAD/online 2>/dev/null)" == "1" ]]; then want=performance; else want=power-saver; fi
    [[ "$(powerprofilesctl get 2>/dev/null)" == "$want" ]] || powerprofilesctl set "$want"
}
apply
upower --monitor | while read -r _; do sleep 1; apply; done
