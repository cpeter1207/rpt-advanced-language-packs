"""Select packages for a PR, including all packages for a shared tooling change."""

import json
import re
import subprocess
import sys
from pathlib import Path


def main():
    base, head = sys.argv[1:]
    locales = {p.parent.name for p in Path("locales").glob("*/changelog")}
    if not locales or any(not re.fullmatch(r"[a-z]+(?:-[a-z]+)*", k) for k in locales):
        raise SystemExit("Invalid locale directory inventory")
    changes = subprocess.check_output(
        ["git", "diff", "--no-renames", "--name-only", "-z", base, head]
    )
    selected = set()
    for name in changes.decode().split("\0"):
        if not name:
            continue
        parts = Path(name).parts
        if parts[0] != "locales":
            selected.update(locales)
        elif len(parts) < 3 or parts[1] not in locales:
            raise SystemExit(f"Missing package metadata for {name}")
        else:
            selected.add(parts[1])
    print(json.dumps(sorted(selected)))


if __name__ == "__main__":
    main()
