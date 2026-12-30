#!/usr/bin/env bash
# Installs the pinned Blood compiler on a GitHub runner, checked against the release checksums.
set -euo pipefail
version=0.0.28
case "$(uname -sm)" in
  "Linux x86_64") host=linux-x86_64; sum=6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b ;;
  "Linux aarch64") host=linux-arm64; sum=657610f36a2c0b04148a651f2f1308f58ef304e11f2991a4b7e0ad2207db1bce ;;
  "Darwin arm64") host=macos-arm64; sum=67037f4b13d6e8eacfd9f320dac2a02f9f6fe393263bed06d02ba281db2d9ee1 ;;
  *) echo "no Blood compiler for $(uname -sm)" >&2; exit 1 ;;
esac
archive="$RUNNER_TEMP/blood.tar.gz"
curl -fsSL -o "$archive" "https://github.com/anomalyco/blood/releases/download/v$version/blood-$version-$host.tar.gz"
echo "$sum  $archive" | shasum -a 256 -c -
mkdir "$RUNNER_TEMP/blood"
tar -xzf "$archive" -C "$RUNNER_TEMP/blood"
echo "$RUNNER_TEMP/blood" >> "$GITHUB_PATH"
