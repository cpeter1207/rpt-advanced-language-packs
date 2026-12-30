#!/bin/bash
set -euo pipefail
if [[ $1 == setup ]]; then exit 0; fi
test "$1" = native
mkdir qualified
docker run --rm -v "$PWD:/src:ro" -v "$PWD/qualified:/qualified" \
    -w "/src/locales/$2" -e QUALIFIED_PACKAGES=/qualified \
    ghcr.io/cpeter1207/rpt-advanced-quality-debian13:latest bash -ec '
        test "$(dpkg --print-architecture)" = "$1"
        for script in build-package.sh tests/*.sh; do bash -n "$script"; done
        shellcheck build-package.sh tests/*.sh
        ruff check --no-cache tests/*.py
        ruff format --check --no-cache tests/*.py
        bash tests/check-signed.sh
    ' bash "$3"
