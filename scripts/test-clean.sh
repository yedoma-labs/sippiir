#!/usr/bin/env bash
# Runs a built sippiir against throwaway projects: only what Git ignores may move to the trash.
set -euo pipefail
program=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
work=$(mktemp -d "$HOME/sippiir-test.XXXXXX")
trap 'rm -rf "$work"' EXIT
mkdir "$work/home"
for name in ignored tracked plain; do
  mkdir -p "$work/projects/$name/build"
  touch "$work/projects/$name/build.gradle.kts" "$work/projects/$name/build/output"
done
for name in ignored tracked; do
  git -C "$work/projects/$name" init -q
  echo build/ > "$work/projects/$name/.gitignore"
done
git -C "$work/projects/tracked" add -f build

clean() { HOME="$work/home" "$program" clean --all "$@" "$work/projects"; }
fail() { echo "error: $1" >&2; exit 1; }

echo | clean
if echo 9 | clean; then fail "accepted a number that is not in the list"; fi
clean --older 1 --yes
[ -d "$work/projects/ignored/build" ] || fail "moved something without a choice"
clean --yes
[ ! -e "$work/projects/ignored/build" ] || fail "did not move the ignored directory"
[ -d "$work/projects/tracked/build" ] || fail "moved a directory with tracked files"
[ -d "$work/projects/plain/build" ] || fail "moved a directory outside of Git"
echo "ok"
