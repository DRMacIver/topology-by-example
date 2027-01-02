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
MODULE = "TopologyByExample.Forcing.Logic"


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


def selection(root: Path) -> list[Path]:
    lean = root / "lean"
    package = lean / "Foundations"
    config = tomllib.loads((package / "lakefile.toml").read_text())
    manifest = json.loads((package / "lake-manifest.json").read_bytes())
    if config.get("require") or manifest["packages"]:
        raise ValueError("the standalone package must have no dependencies")
    (lib,) = config["lean_lib"]
    if lib["srcDir"] != ".." or lib["roots"] != [MODULE] or MODULE not in lib["globs"]:
        raise ValueError(f"expected {MODULE} as a standalone library root")
    directory = lean.joinpath(*MODULE.split("."))
    paths = [directory.with_suffix(".lean"), *sorted(directory.rglob("*.lean"))]
    files = {".".join(p.relative_to(lean).with_suffix("").parts): p for p in paths}
    headers = dict(import_headers(lean, paths))
    names = reachable(lib["globs"], {name: headers[p] for name, p in files.items()})
    return [files[name] for name in sorted(names)]


def export(root: Path, sources: list[Path], target: Path) -> None:
    """Make a deterministic, dependency-free archive. Never overwrite another file."""
    lean = root / "lean"
    package = lean / "Foundations"
    files = {p.relative_to(lean).as_posix(): p.read_bytes() for p in sources}
    files["LICENSE"] = (root / "LICENSE").read_bytes()
    files["lean-toolchain"] = (lean / "lean-toolchain").read_bytes()
    for filename in ("README.md", "lake-manifest.json", "lakefile.toml"):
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
