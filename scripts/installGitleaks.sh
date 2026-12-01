#!/usr/bin/env bash
# Installs the pinned gitleaks (Linux x64) into a directory: CI's secret scans
# and the Heroku build's bundle scan. Checksummed: CI jobs hold a GITHUB_TOKEN
# and Heroku builds hold config vars, so the binary must be the one we pinned.
# Byte-identical in every repo (metadata/pairs.json; copied by hand to the repos
# outside it): bump the version here, in all of them at once.
#
#   bash scripts/installGitleaks.sh <dir>
set -euo pipefail

dest=${1:?usage: installGitleaks.sh <dir>}
VERSION=8.30.1
SHA256=551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb
TARBALL="gitleaks_${VERSION}_linux_x64.tar.gz"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -sSfL --retry 3 --retry-all-errors -o "$tmp/$TARBALL" \
  "https://github.com/gitleaks/gitleaks/releases/download/v${VERSION}/${TARBALL}"
echo "$SHA256  $tmp/$TARBALL" | sha256sum -c - > /dev/null
tar -xzf "$tmp/$TARBALL" -C "$tmp" gitleaks
mkdir -p "$dest"
mv "$tmp/gitleaks" "$dest/gitleaks"
"$dest/gitleaks" version
