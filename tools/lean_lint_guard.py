"""Refuse environment lints that load most of the Lean library, and run the rest.

`lake lint` runs this through `lean/LintGuard.lean`. A linter process maps the compiled files of
every module it imports, and each worktree has its own copy of them. On 2026-12-28 full lints running
in several worktrees filled the macOS vnode table, which stopped launchd and panicked the kernel.
CI lints changed modules on warm runs and every module, in waves, on cold ones.

Only the standard library is used: CI runs this outside the project's virtual environment.
"""

from __future__ import annotations

import os
from pathlib import Path
import re
import sys

# Library modules a lint may load, counting everything its targets import. On 2026-12-28 every module
# but the root `TopologyByExample` (9257) loaded under 2000, and a batch of 600 solutions 4700. Vendored libraries, which have their own
# source directories, are not counted.
LIMIT = 2500
IMPORT = re.compile(r"^(?:public\s+)?(?:meta\s+)?import\s+(?:all\s+)?(\S+)", re.MULTILINE)
ADVICE = """\
Lint only the modules you changed, after building them:
    lake lint -- --no-build TopologyByExample.Theorems.<Module>
CI covers the rest of the library. Do not work through it locally in smaller pieces."""


def loaded(modules: list[str], lean: Path = Path("."), limit: int = LIMIT) -> int:
    """Count the library modules that linting `modules` loads, stopping once past `limit`."""
    seen: set[str] = set()
    queue = list(modules)
    while queue and len(seen) <= limit:
        module = queue.pop()
        if module in seen:
            continue
        try:
            source = lean.joinpath(*module.split(".")).with_suffix(".lean").read_text(encoding="utf-8")
        except FileNotFoundError:
            continue  # Mathlib and other dependencies, or a name the linter will reject
        seen.add(module)
        queue.extend(IMPORT.findall(source))
    return len(seen)


def check(modules: list[str], lean: Path = Path("."), limit: int = LIMIT) -> None:
    """Exit with an explanation if linting `modules` amounts to a full lint."""
    if not modules:
        raise SystemExit(f"Full Lean lints are blocked: they crash the machine.\n{ADVICE}")
    if loaded(modules, lean, limit) > limit:
        raise SystemExit(f"Lint blocked: these targets load more than {limit} library modules, and "
                         f"lints that size crash the machine.\n{ADVICE}")


def main(argv: list[str]) -> None:
    check([arg for arg in argv if not arg.startswith("-")])
    lake = os.environ.get("LAKE", "lake")
    os.execvp(lake, [lake, "exe", "batteries/runLinter", *argv])


if __name__ == "__main__":
    main(sys.argv[1:])
