#!/usr/bin/env bash
set -euo pipefail

# Plasma sources scripts in this directory at session startup.
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
directory="$config_home/plasma-workspace/env"
destination="$directory/zeromouse-cursors.sh"

content='# Managed by ZeroMouse configure-user-cursors.sh
if command -v kreadconfig6 >/dev/null 2>&1; then
    zeromouse_theme="$(kreadconfig6 --file kcminputrc --group Mouse --key cursorTheme)"
    zeromouse_size="$(kreadconfig6 --file kcminputrc --group Mouse --key cursorSize)"
elif command -v kreadconfig5 >/dev/null 2>&1; then
    zeromouse_theme="$(kreadconfig5 --file kcminputrc --group Mouse --key cursorTheme)"
    zeromouse_size="$(kreadconfig5 --file kcminputrc --group Mouse --key cursorSize)"
fi
if [ "${zeromouse_theme:-}" = ZeroMouse ]; then
    export XCURSOR_THEME=ZeroMouse
    case "${zeromouse_size:-}" in
        ""|*[!0-9]*) ;;
        *) export XCURSOR_SIZE="$zeromouse_size" ;;
    esac
fi
unset zeromouse_theme zeromouse_size'

case "${1:-install}" in
    install)
        if [[ -e "$destination" || -L "$destination" ]]; then
            if [[ ! -L "$destination" && "$(cat "$destination")" == "$content" ]]; then
                echo "ZeroMouse Plasma cursor configuration is already installed."
                exit 0
            fi
            echo "Refusing to overwrite $destination" >&2
            exit 1
        fi
        mkdir -p "$directory"
        (set -o noclobber; printf '%s\n' "$content" > "$destination")
        echo "Installed $destination. Log out and back in to apply it."
        ;;
    remove)
        if [[ ! -e "$destination" && ! -L "$destination" ]]; then
            exit 0
        fi
        if [[ -L "$destination" || "$(cat "$destination")" != "$content" ]]; then
            echo "Refusing to remove modified file $destination" >&2
            exit 1
        fi
        rm -- "$destination"
        echo "Removed ZeroMouse Plasma cursor configuration. Log out and back in to apply it."
        ;;
    *)
        echo "Usage: $0 [install|remove]" >&2
        exit 2
        ;;
esac
