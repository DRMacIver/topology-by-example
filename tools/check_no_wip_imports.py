"""Lint that no non-Wip Lean module imports any TopologyByExample.Wip module.

Anything needed by the main library, open-problem statements/solutions, or study
certificates must live outside `lean/TopologyByExample/Wip/`.

Run from the repository root:
    uv run tools/check_no_wip_imports.py
"""
from __future__ import annotations

from pathlib import Path
import re
import sys

IMPORT_RE = re.compile(
    r"^(?:(?:public|meta|private)\s+)*import\s+(?:all\s+)?([A-Za-z0-9_.]+)\b"
)
WIP_PREFIX = "TopologyByExample.Wip"


def header_lines(source: str, chunk: int = 4096):
    """The lines of ``source`` as ``source.splitlines()`` gives them, split a piece at a time
    (each piece ends at a line feed, so the lines are the same): a reader of the header stops
    after the imports, without splitting the thousands of lines below them."""
    start = 0
    while start < len(source):
        end = source.find("\n", start + chunk)
        if end < 0:
            yield from source[start:].splitlines()
            return
        yield from source[start:end + 1].splitlines()
        start = end + 1


def header_imports(source: str) -> list[str]:
    """Return imported module names from the header, skipping Lean comments."""
    result: list[str] = []
    depth = 0
    for line in header_lines(source):
        code: list[str] = []
        for part in re.split(r"(/-|-/|--)", line):
            if part == "/-":
                depth += 1
            elif part == "-/" and depth:
                depth -= 1
            elif not depth:
                if part == "--":
                    break
                code.append(part)
        stripped = "".join(code).strip()
        if not stripped or stripped in {"module", "prelude"}:
            continue
        if match := IMPORT_RE.match(stripped):
            result.append(match.group(1))
        elif not re.search(r"\bimport\b", stripped):
            return result
    return result


def is_wip_module(module: str) -> bool:
    return module == WIP_PREFIX or module.startswith(WIP_PREFIX + ".")


def find_wip_import_violations(lean_dir: Path = Path("lean")) -> list[tuple[str, str]]:
    """Return sorted (non_wip_file, wip_import) pairs across `lean_dir`."""
    try:
        from topology_by_example._query import scan_lean_dir_imports as _native_scan
    except ImportError:
        _native_scan = None
    violations: list[tuple[str, str]] = []
    if _native_scan is not None:
        for rel, imps in _native_scan(str(lean_dir), ["Textbooks", "vendor"], []):
            if rel.startswith("TopologyByExample/Wip/"):
                continue
            for imp in imps:
                if is_wip_module(imp):
                    violations.append((rel, imp))
        return violations
    for path in sorted(lean_dir.rglob("*.lean")):
        rel_parts = path.relative_to(lean_dir).parts
        if any(p.startswith(".lake") for p in rel_parts):
            continue
        if rel_parts[0] in {"Textbooks", "vendor"}:
            continue
        if len(rel_parts) >= 2 and rel_parts[0] == "TopologyByExample" and rel_parts[1] == "Wip":
            continue
        text = path.read_text(encoding="utf-8", errors="replace")
        for imp in header_imports(text):
            if is_wip_module(imp):
                violations.append((path.relative_to(lean_dir).as_posix(), imp))
    return violations


def main() -> int:
    lean_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("lean")
    violations = find_wip_import_violations(lean_dir)
    if violations:
        print(
            f"Found {len(violations)} non-Wip import(s) of {WIP_PREFIX}:",
            file=sys.stderr,
        )
        for rel_path, imp in violations:
            print(f"  lean/{rel_path} -> {imp}", file=sys.stderr)
        print(
            "Promote shared mathematics out of lean/TopologyByExample/Wip/ before importing it.",
            file=sys.stderr,
        )
        return 1
    print(f"OK: no non-Wip modules import {WIP_PREFIX}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
