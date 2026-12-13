"""Lint selected modules or all solutions in bounded batches after a complete build.

From lean/, run `lake lint -- --no-build TopologyByExample` first to prepare
the driver, then `lake env python3 ../tools/lean_solution_lint.py`.
"""

from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

SOURCES = Path("TopologyByExample/OpenProblems/Solutions")
LIB = Path(".lake/build/lib/lean")
DRIVER = ".lake/packages/batteries/.lake/build/bin/runLinter"
BATCH_SIZE = 256


def lint_batch(modules: list[str]) -> None:
    """Use a fresh process per batch so imported environments never accumulate."""
    if len(modules) == 1:
        subprocess.run([DRIVER, "--no-build", modules[0]], check=True)
        return

    # Batteries selects declarations by the root of the target module name.
    # Keep the import file under TopologyByExample, in the existing search path.
    with TemporaryDirectory(dir=LIB / "TopologyByExample", prefix="Lint") as directory:
        source = Path(directory) / "Batch.lean"
        source.write_text("".join(f"import {m}\n" for m in modules), encoding="utf-8")
        target = f"TopologyByExample.{source.parent.name}.Batch"
        print(f"Linting {len(modules)} modules from {modules[0]} to {modules[-1]}", flush=True)
        result = subprocess.run(["lean", "-R", str(LIB), "-o", str(source.with_suffix(".olean")),
                                 str(source)])
        if result.returncode == 0:
            # Never retry or suppress a lint failure.
            subprocess.run([DRIVER, "--no-build", target], check=True)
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
            raise ValueError(f"Cannot generate a Lean import for {module}")
    for offset in range(0, len(modules), BATCH_SIZE):
        lint_batch(modules[offset:offset + BATCH_SIZE])


if __name__ == "__main__":
    main(sys.argv[1:])
