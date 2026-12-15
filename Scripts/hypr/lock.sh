#!/usr/bin/env bash
#
# Lanza el lockscreen en Quickshell (capa viva con blur del compositor).
# Evita instancias duplicadas: si ya hay un lock corriendo, no abre otro
# (importante porque hypridle lo llama antes de suspender y SUPER+ESC también).
#
# Config del lock: ~/.config/quickshell/lock/ (shell.qml + LockContent.qml)
# Blur: layerrule sobre el namespace "quickshell-lock" en windowrules.lua
#
set -euo pipefail

if pgrep -f "qs -c lock" >/dev/null 2>&1; then
    exit 0
fi

exec qs -c lock
