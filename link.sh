#!/usr/bin/env bash
set -euo pipefail

if (( $# != 1 )); then
  printf 'usage: %s TARGET\n' "$0" >&2
  exit 2
fi

repo="$(cd -- "$(dirname -- "$0")" && pwd)"
target="$(readlink -m -- "$1")"

link() {
  local source="$1"
  local destination="$2"

  mkdir -p -- "$(dirname -- "$destination")"

  if [[ -L "$destination" ]]; then
    if [[ "$(readlink -f -- "$destination")" == "$source" ]]; then
      printf 'exists %s\n' "$destination"
    else
      printf 'skip %s (conflict)\n' "$destination"
    fi
    return
  fi

  if [[ -e "$destination" ]]; then
    printf 'skip %s (exists)\n' "$destination"
    return
  fi

  ln -s -- "$source" "$destination"
  printf 'link %s -> %s\n' "$destination" "$source"
}

link "$repo/AGENTS.md" "$target/AGENTS.md"

if [[ -d "$repo/skills" ]]; then
  for source in "$repo"/skills/*; do
    [[ -e "$source" ]] || continue
    link "$source" "$target/skills/$(basename -- "$source")"
  done
fi

if [[ -d "$repo/prompts" ]]; then
  for source in "$repo"/prompts/*.md; do
    [[ -e "$source" ]] || continue
    link "$source" "$target/prompts/$(basename -- "$source")"
  done
fi
