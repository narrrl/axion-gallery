#!/usr/bin/env bash
# Point axion-gallery-bin at a new release: rewrite pkgver, reset pkgrel,
# refresh the checksum and regenerate .SRCINFO.
#
# Usage: aur/update.sh 0.11.0
set -euo pipefail

version="${1:-}"
if [[ -z $version ]]; then
  echo "usage: ${0##*/} <version>" >&2
  exit 2
fi

cd "$(dirname "$(readlink -f "$0")")/axion-gallery-bin"
sed -i -e "s/^pkgver=.*/pkgver=$version/" -e "s/^pkgrel=.*/pkgrel=1/" PKGBUILD
updpkgsums
rm -f -- *.tar.gz
makepkg --printsrcinfo > .SRCINFO
echo "updated axion-gallery-bin to $version"
