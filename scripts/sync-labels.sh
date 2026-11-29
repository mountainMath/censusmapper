#!/usr/bin/env bash
# Create or update the labels in .github/labels.yml on the GitHub repo.
# Requires the GitHub CLI (gh), logged in with access to the repo.
# Existing labels not in the file are left alone.
set -euo pipefail

REPO="${1:-mountainMath/censusmapper}"
FILE="$(dirname "$0")/../.github/labels.yml"

name=""; color=""; desc=""
flush() {
  if [[ -n "$name" ]]; then
    gh label create "$name" --repo "$REPO" --color "$color" --description "$desc" --force
  fi
}
while IFS= read -r line; do
  case "$line" in
    "- name: "*) flush; name="${line#- name: }"; color=""; desc="" ;;
    "  color: "*) color="${line#  color: }" ;;
    "  description: "*) desc="${line#  description: }" ;;
  esac
done < "$FILE"
flush
