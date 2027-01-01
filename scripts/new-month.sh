#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: %s YYYY-MM\n' "${0##*/}" >&2
}

if [[ $# -ne 1 || ! "$1" =~ ^[0-9]{4}-(0[1-9]|1[0-2])$ ]]; then
  usage
  exit 2
fi

month="$1"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dir="$root/work/$month"

mkdir -p "$dir/photos" "$dir/author" "$dir/references"
if [[ ! -e "$dir/input.md" && ! -L "$dir/input.md" ]]; then
  # noclobber protects the existing input even if two initializations run concurrently.
  (
    set -o noclobber
    sed "s/{{MONTH}}/$month/g" "$root/templates/monthly-input.md" > "$dir/input.md"
  )
else
  printf 'Existing input kept: %s\n' "$dir/input.md"
fi

printf 'Ready: %s\n' "$dir"
