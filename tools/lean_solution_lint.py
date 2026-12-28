"""Lint selected modules or all solutions in bounded batches after a complete build.

CI runs this from lean/ as `lake env python3 ../tools/lean_solution_lint.py`. Anywhere else,
`lean_lint_guard.py` refuses selections that load most of the library.
"""

import os
from pathlib import Path
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import lean_lint_guard  # noqa: E402

SOURCES = Path("TopologyByExample/OpenProblems/Resolved")
LIB = Path(".lake/build/lib/lean")
BATCH_SIZE = 600


def lint_batch(modules: list[str], *, only: bool = False) -> None:
    """Use a fresh process per batch so imported environments never accumulate."""
    if not modules:
        return
    print(f"Linting {len(modules)} modules from {modules[0]} to {modules[-1]}", flush=True)
    cmd = ["lean", "--run", "../tools/lint_modules.lean"]
    if only:
        cmd.append("--only")
    cmd.extend(modules)
    result = subprocess.run(cmd)
    if result.returncode != 2 or len(modules) == 1:
        result.check_returncode()
        return

    # Independent solutions can define conflicting names. If imports do not
    # compose, split until every module can be checked in its own environment.
    middle = len(modules) // 2
    lint_batch(modules[:middle], only=only)
    lint_batch(modules[middle:], only=only)


def solution_modules() -> list[str]:
    modules = []
    for source in sorted(SOURCES.rglob("*.lean")):
        parts = source.with_suffix("").parts
        modules.append(".".join(parts))
    if not modules:
        raise SystemExit(f"No Lean solutions found under {SOURCES}")
    return modules


def main(argv: list[str] | None = None) -> None:
    raw = list(argv) if argv is not None else []
    only = False
    selected: list[str] = []
    i = 0
    while i < len(raw):
        arg = raw[i]
        if arg == "--only":
            only = True
        elif arg == "--from-file":
            i += 1
            selected.extend(
                line.strip()
                for line in Path(raw[i]).read_text(encoding="utf-8").splitlines()
                if line.strip()
            )
        else:
            selected.append(arg)
        i += 1

    modules = selected if (selected or only) else solution_modules()
    if not modules:
        return
    for module in modules:
        if not all(part.isidentifier() for part in module.split(".")):
            raise ValueError(f"Invalid module name {module}")
    # CI's runners lint one wave at a time and are discarded afterwards.
    if os.environ.get("GITHUB_ACTIONS") != "true":
        lean_lint_guard.check(modules)
    for offset in range(0, len(modules), BATCH_SIZE):
        batch = modules[offset:offset + BATCH_SIZE]
        if only:
            lint_batch(batch, only=True)
        else:
            lint_batch(batch)


if __name__ == "__main__":
    main(sys.argv[1:])
