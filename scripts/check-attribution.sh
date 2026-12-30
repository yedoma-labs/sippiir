#!/usr/bin/env bash
# Rejects tool attribution in text read from stdin (commit messages, pull request titles and bodies).
set -euo pipefail
if found=$(grep -n -i -E '^co-authored-by:|^[a-z-]+-session:|generated (with|by) |/code/session_'); then
  printf 'error: attribution is not allowed:\n%s\n' "$found" >&2
  exit 1
fi
