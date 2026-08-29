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
  - $HOME/missing
YAML

out=$(HOME="$tmp/home" "$root/bin/path-doctor" --config "$tmp/path.yaml")
printf '%s\n' "$out" | grep -q "ok      $tmp/home/bin"
printf '%s\n' "$out" | grep -q "missing $tmp/home/missing"

set +e
HOME="$tmp/home" "$root/bin/path-doctor" --config "$tmp/path.yaml" --strict >/dev/null
code=$?
set -e
[ "$code" -eq 1 ]

json=$(HOME="$tmp/home" "$root/bin/path-doctor" --config "$tmp/path.yaml" --json)
printf '%s\n' "$json" | grep -q 'exists.*true'
printf '%s\n' "$json" | grep -q 'exists.*false'

bash -n "$root/.profile" "$root/bin/path-doctor" "$root/tests/check.sh"
printf 'ok\n'
