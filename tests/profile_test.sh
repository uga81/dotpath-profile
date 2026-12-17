#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/home/bin" "$tmp/home/.local/bin"
cat > "$tmp/path.yaml" <<'YAML'
dirs:
  - $HOME/bin
  - $HOME/.local/bin
YAML

PATH_CONFIG="$tmp/path.yaml" HOME="$tmp/home" sh -c '. "$1/.profile"; printf "%s\n" "$PATH"' sh "$root" > "$tmp/path"
grep -q "$tmp/home/bin" "$tmp/path"
grep -q "$tmp/home/.local/bin" "$tmp/path"
printf 'ok\n'
