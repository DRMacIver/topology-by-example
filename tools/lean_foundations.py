#!/usr/bin/env python3
"""Check or export the Lean-only membership library from its production sources."""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import subprocess
import sys
import tomllib
import zipfile

from vendor_mathlib import import_headers

ROOT = Path(__file__).resolve().parents[1]
PUBLIC = "TopologyByExample.Foundations"
LOGIC = "TopologyByExample.Forcing.Logic"


def reachable(roots: list[str], graph: dict[str, set[str]]) -> set[str]:
    """Reject a dependency on any external package, including a transitive one."""
    pending = set(roots)
    selected = set()
    while pending:
        name = pending.pop()
        if name not in graph:
            raise ValueError(f"missing foundation source {name}")
        selected.add(name)
        for dep in graph[name]:
            if dep.partition(".")[0] in ("Init", "Lean", "Std"):
                continue
            if dep not in graph:
                raise ValueError(f"{name} imports {dep} outside the membership library")
            if dep not in selected:
                pending.add(dep)
    return selected


def library_sources(lean: Path) -> dict[str, Path]:
    """Index the public API and the original tree, which also contains TBE bridges."""
    result = {}
    for module in (PUBLIC, LOGIC):
        directory = lean.joinpath(*module.split("."))
        for path in (directory.with_suffix(".lean"), *sorted(directory.rglob("*.lean"))):
            name = ".".join(path.relative_to(lean).with_suffix("").parts)
            if name in result:
                raise ValueError(f"duplicate module {name} at {path} and {result[name]}")
            if not path.is_file():
                raise ValueError(f"missing foundation source {name}")
            result[name] = path
    return result


def checked_modules(lib: dict, graph: dict[str, set[str]]) -> set[str]:
    """Lake entry points are explicit. Public modules must be reachable without tests."""
    roots = [PUBLIC, LOGIC]
    targets = lib["globs"]
    if (lib["srcDir"] != ".." or lib["roots"] != roots
            or not set(roots) <= set(targets)):
        raise ValueError(f"expected standalone library roots {roots}")
    public = reachable(roots, graph)
    selected = reachable(targets, graph)
    for module in sorted(graph):
        if not module.startswith(PUBLIC + "."):
            continue
        if module.startswith((PUBLIC + ".Tests.", PUBLIC + ".Examples.")):
            if module in public:
                raise ValueError(f"library imports a client {module}")
            if module not in selected:
                raise ValueError(f"unbuilt foundation client {module}")
        elif module not in public:
            raise ValueError(f"unreachable public module {module}")
    return selected


def selection(root: Path) -> list[Path]:
    lean = root / "lean"
    package = lean / "Foundations"
    config = tomllib.loads((package / "lakefile.toml").read_text())
    manifest = json.loads((package / "lake-manifest.json").read_bytes())
    if config.get("require") or manifest["packages"]:
        raise ValueError("the standalone package must have no dependencies")
    (lib,) = config["lean_lib"]
    files = library_sources(lean)
    headers = dict(import_headers(lean, list(files.values())))
    names = checked_modules(lib, {name: headers[p] for name, p in files.items()})
    return [files[name] for name in sorted(names)]


def export(root: Path, sources: list[Path], target: Path) -> None:
    """Make a deterministic, dependency-free archive. Never overwrite another file."""
    lean = root / "lean"
    package = lean / "Foundations"
    files = {p.relative_to(lean).as_posix(): p.read_bytes() for p in sources}
    files["LICENSE"] = (root / "LICENSE").read_bytes()
    files["lean-toolchain"] = (lean / "lean-toolchain").read_bytes()
    for filename in ("README.md", "MIGRATION.md", "lake-manifest.json", "lakefile.toml"):
        files[filename] = (package / filename).read_bytes()
    # The archive has its own root. Every Lean source stays byte-for-byte identical.
    config = files["lakefile.toml"].replace(b'srcDir = ".."', b'srcDir = "."')
    if tomllib.loads(config.decode())["lean_lib"][0]["srcDir"] != ".":
        raise ValueError("could not relocate the Lake source directory")
    files["lakefile.toml"] = config
    with zipfile.ZipFile(target, "x") as archive:
        for name, data in sorted(files.items()):
            archive.writestr(zipfile.ZipInfo(name), data, compress_type=zipfile.ZIP_DEFLATED)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--export", type=Path, metavar="FILE.zip", help="create a new zip file")
    parser.add_argument("--list", action="store_true", help="print the selected Lean sources")
    args = parser.parse_args()
    try:
        paths = selection(ROOT)
        if args.export:
            export(ROOT, paths, args.export)
        if args.list:
            for path in paths:
                print(path.relative_to(ROOT))
        else:
            print(f"Foundations checked, {len(paths)} Lean files and no external libraries")
    except (KeyError, OSError, ValueError, subprocess.CalledProcessError) as exc:
        print(f"Foundations check failed: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
