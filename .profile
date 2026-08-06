# ~/.profile: local bin PATH setup
# shellcheck shell=sh

add_path() {
    [ -d "$1" ] || return 0
    case ":${PATH}:" in
        *":$1:"*) return 0 ;;
    esac
    PATH="$1:${PATH}"
}

add_path "$HOME/.local/bin"
add_path "$HOME/bin"
add_path "/usr/local/bin"

export PATH
