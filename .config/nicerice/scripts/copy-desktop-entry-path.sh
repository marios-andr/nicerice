#!/usr/bin/env bash
# usage: copy-desktop-entry-path.sh <desktop-entry-id>
# copies the path of the entry's .desktop file to the clipboard

id="${1%.desktop}"
[ -z "$id" ] && exit 0

copy_path() {
    printf '%s' "$1" | wl-copy
    exit 0
}

IFS=: read -ra dirs <<< "${XDG_DATA_HOME:-$HOME/.local/share}:${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"

for d in "${dirs[@]}"; do
    app="$d/applications"
    [ -d "$app" ] || continue

    [ -f "$app/$id.desktop" ] && copy_path "$app/$id.desktop"

    if [[ $id == *-* ]]; then
        while IFS= read -r f; do
            rel="${f#"$app"/}"
            rel="${rel%.desktop}"
            [ "${rel//\//-}" = "$id" ] && copy_path "$f"
        done < <(find "$app" -mindepth 2 -name '*.desktop' 2>/dev/null)
    fi
done

exit 0
