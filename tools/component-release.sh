#!/bin/bash
set -euo pipefail
tag=$GITHUB_REF_NAME
[[ $tag =~ ^([a-z][a-z-]*)/v(1\.[0-9]+\.[0-9]+)$ ]]
locale=${BASH_REMATCH[1]}
version=$(dpkg-parsechangelog -l"locales/$locale/changelog" -SVersion)
test "${version%-*}" = "${tag#*/v}"
name=rpt-advanced-lang-$locale
package=${name}_${version}_all.deb
for arch in amd64 arm64; do
  test "$(dpkg-deb -f "$arch/$package" Package)" = "$name"
  test "$(dpkg-deb -f "$arch/$package" Version)" = "$version"
done
cmp "amd64/$package" "arm64/$package"
mkdir release
cp "amd64/$package" release/
git archive --format=tar.gz --prefix="$name/" -o "release/$name-$version.tar.gz" HEAD -- "locales/$locale" tools/build-package.sh
