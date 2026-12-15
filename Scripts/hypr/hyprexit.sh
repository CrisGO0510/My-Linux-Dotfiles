#!/usr/bin/env sh

# Cierra la sesion de Hyprland (bajo Lua dispatch espera una expresion).
hyprctl dispatch 'hl.dsp.exit()'
