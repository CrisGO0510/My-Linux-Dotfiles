#!/usr/bin/env bash
# Borra de la papelera lo eliminado hace más de TRASH_DAYS días, según el
# DeletionDate del .trashinfo (el mtime del archivo no refleja cuándo se borró).
set -euo pipefail

trash="${TRASH_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/Trash}"
days="${TRASH_DAYS:-30}"
cutoff=$(date -d "$days days ago" +%Y-%m-%dT%H:%M:%S)

shopt -s nullglob
for info in "$trash"/info/*.trashinfo; do
    name=$(basename "$info" .trashinfo)
    file="$trash/files/$name"

    if [[ ! -e "$file" && ! -L "$file" ]]; then
        rm -f -- "$info"
        continue
    fi

    date_del=$(sed -n 's/^DeletionDate=//p' "$info" | head -n1)
    # El formato ISO se compara bien como texto; sin fecha válida no se toca.
    [[ "$date_del" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}$ ]] || continue

    if [[ "$date_del" < "$cutoff" ]]; then
        rm -rf -- "$file"
        rm -f -- "$info"
    fi
done
