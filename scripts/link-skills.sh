#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
target="${1:-.claude/skills}"
mkdir -p "$target"
for skill in "$root"/skills/*/; do
  name="$(basename "$skill")"
  ln -sfn "$skill" "$target/$name"
  echo "linked $name"
done
