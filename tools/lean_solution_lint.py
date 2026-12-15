"""Lint selected modules or all solutions in bounded batches after a complete build.

From lean/, run `lake lint -- --no-build TopologyByExample` first to prepare
the driver, then `lake env python3 ../tools/lean_solution_lint.py`.
"""

from pathlib import Path
import subprocess
import sys

SOURCES = Path("TopologyByExample/OpenProblems/Solutions")
LIB = Path(".lake/build/lib/lean")
BATCH_SIZE = 256


def lint_batch(modules: list[str]) -> None:
    """Use a fresh process per batch so imported environments never accumulate."""
    print(f"Linting {len(modules)} modules from {modules[0]} to {modules[-1]}", flush=True)
    result = subprocess.run(["lean", "--run", "../tools/lint_modules.lean", *modules])
    if result.returncode != 2 or len(modules) == 1:
        result.check_returncode()
        return

    # Independent solutions can define conflicting names. If imports do not
    # compose, split until every module can be checked in its own environment.
    middle = len(modules) // 2
    lint_batch(modules[:middle])
    lint_batch(modules[middle:])


def solution_modules() -> list[str]:
    modules = []
    for source in sorted(SOURCES.rglob("*.lean")):
        parts = source.with_suffix("").parts
        modules.append(".".join(parts))
    if not modules:
        raise SystemExit(f"No Lean solutions found under {SOURCES}")
    return modules


def main(selected: list[str] | None = None) -> None:
    modules = selected or solution_modules()
    for module in modules:
        if not all(part.isidentifier() for part in module.split(".")):
            raise ValueError(f"Invalid module name {module}")
    for offset in range(0, len(modules), BATCH_SIZE):
        lint_batch(modules[offset:offset + BATCH_SIZE])


if __name__ == "__main__":
    main(sys.argv[1:])
