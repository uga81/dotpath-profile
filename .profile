# ~/.profile: local bin PATH setup
# shellcheck shell=sh

add_path() {
    [ -d "$1" ] || return 0
    case ":${PATH}:" in
        *":$1:"*) return 0 ;;
    esac
    PATH="$1:${PATH}"
}

PATH_CONFIG="${PATH_CONFIG:-${XDG_CONFIG_HOME:-$HOME/.config}/path-dirs.yaml}"

if [ -r "$PATH_CONFIG" ]; then
    while IFS= read -r line || [ -n "$line" ]; do
        case "$line" in
            "- "*)
                dir=${line#- }
                case "$dir" in
                    '$HOME/'*) dir="$HOME/${dir#\$HOME/}" ;;
                esac
                add_path "$dir"
                ;;
        esac
    done < "$PATH_CONFIG"
else
    add_path "$HOME/.local/bin"
    add_path "$HOME/bin"
    add_path "/usr/local/bin"
fi

export PATH
