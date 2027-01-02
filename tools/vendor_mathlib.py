#!/usr/bin/env python3
"""Select and verify the project's local Mathlib package. See lean/vendor/README.md."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import subprocess
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPOSITORY = "https://github.com/leanprover-community/mathlib4.git"
COMMIT = "d747d5237e0ed5c590edf2e8a9bf17702373c0a4"
LIBRARIES = ("Mathlib", "Counterexamples", "Cache")
SUPPORT = {
    ".gitignore",
    "LICENSE",
    "Cache/README.md",
    "Cache/SECURITY.md",
    "lake-manifest.json",
    "lakefile.lean",
    "lean-toolchain",
}
SNAPSHOT = "snapshot.json"


def sources(directory: Path):
    for folder, dirs, names in os.walk(directory):
        dirs[:] = [d for d in dirs if not d.startswith(".") and d != "vendor"]
        for name in names:
            if name.endswith(".lean"):
                yield Path(folder) / name


def import_headers(lean: Path, paths: list[Path]):
    """Use the pinned Lean parser, including public, meta and import-all headers.

    --deps-json only parses headers. It works before Lake or the cache has run.
    Grouping files keeps process startup cheap without hitting argument limits.
    """
    for start in range(0, len(paths), 256):
        batch = paths[start : start + 256]
        args = [os.path.relpath(path, lean) for path in batch]
        result = subprocess.check_output(["lean", "--deps-json", *args], cwd=lean)
        for path, header in zip(batch, json.loads(result)["imports"], strict=True):
            if header["errors"]:
                raise ValueError(f"{path}: {header['errors']}")
            yield path, {entry["module"] for entry in header["result"]["imports"]}


def imports(lean: Path, paths: list[Path]):
    for path, modules in import_headers(lean, paths):
        yield path, {m for m in modules if m.partition(".")[0] in LIBRARIES}


def crosswalk_modules(directory: Path) -> set[str]:
    # Some records use inline YAML mappings. The crosswalk's module fields
    # are dotted Lean names. Its separate data tests validate the YAML.
    modules = set()
    for path in directory.glob("*.yaml"):
        for line in path.read_text(encoding="utf-8").splitlines():
            modules.update(
                re.findall(
                    r"""\bmodule:\s*['"]?((?:Mathlib|Counterexamples)\.[\w.]+)""",
                    line.partition("#")[0],
                )
            )
    if not modules:
        raise ValueError(f"no module references in {directory}")
    return modules


def closure(graph: dict[str, set[str]], roots: set[str]) -> set[str]:
    selected = set()
    pending = roots.copy()
    while pending:
        module = pending.pop()
        if module in LIBRARIES:
            raise ValueError(f"replace umbrella import {module} with specific modules")
        if module not in graph:
            raise ValueError(f"missing {module}. Use sync --source as in lean/vendor/README.md")
        selected.add(module)
        pending.update(graph[module] - selected)
    return selected


def selection(root: Path, source: Path) -> set[str]:
    lean = root / "lean"
    roots = {"Cache.Main"}
    roots.update(crosswalk_modules(root / "data/crosswalks/steen-seebach--mathlib"))
    files = [path for base in (lean, root / "tools", root / "tests") for path in sources(base)]
    for path, deps in imports(lean, files):
        if deps.intersection(LIBRARIES):
            raise ValueError(f"{path}: replace umbrella imports with specific modules")
        roots.update(deps)

    upstream = [path for lib in LIBRARIES for path in sources(source / lib)]
    graph = {
        ".".join(path.relative_to(source).with_suffix("").parts): deps
        for path, deps in imports(lean, upstream)
    }
    return {m.replace(".", "/") + ".lean" for m in closure(graph, roots)} | SUPPORT


def verify_origin(source: Path, files: dict[str, bytes]) -> None:
    """Reject stale, locally edited or untracked inputs, including the licence."""
    revision = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=source).decode().strip()
    if revision != COMMIT:
        raise ValueError(f"expected Mathlib {COMMIT}, got {revision}")
    tree = subprocess.check_output(["git", "ls-tree", "-r", "-z", "HEAD"], cwd=source)
    blobs = {}
    for record in tree.decode().split("\0"):
        if record:
            header, path = record.split("\t", 1)
            blobs[path] = header.split()[-1]
    for path, content in files.items():
        blob = f"blob {len(content)}\0".encode() + content
        if hashlib.sha1(blob, usedforsecurity=False).hexdigest() != blobs.get(path):
            raise ValueError(f"{source / path} does not match its pinned Git blob")


def adapt_package(files: dict[str, bytes]) -> None:
    """The only edits to upstream files. Leave mathematical modules untouched."""

    def replace(path: str, original: str, replacement: str) -> None:
        if files[path].count(original.encode()) != 1:
            raise ValueError(f"review the local changes to {path} for this Mathlib revision")
        files[path] = files[path].replace(original.encode(), replacement.encode())

    glob = "  globs := #[`Mathlib.+] -- Modified by Topology by Example to select vendored modules.\n"
    replace("lakefile.lean", "lean_lib Mathlib where\n", "lean_lib Mathlib where\n" + glob)
    replace(
        "Cache/Hashing.lean",
        """  let hashes ← rootFiles.mapM fun path =>
    hashFileContents <$> IO.FS.readFile path""",
        f"""  -- Topology by Example changed only the root selection. Keep the upstream cache keys.
  let hashes ← rootFiles.mapM fun path => do
    let text ← IO.FS.readFile path
    return hashFileContents <| if path.fileName == some "lakefile.lean" then
      text.crlfToLf.replace {json.dumps(glob)} ""
    else text""",
    )
    replace(
        "Cache/Hashing.lean",
        """/-- Files to start hashing from. -/
def roots : CacheM <| Array <| Name × FilePath := do
  let mathlibDepPath := (← read).mathlibDepPath
  return #[(`Mathlib, (mathlibDepPath / "Mathlib.lean"))]

""",
        "-- Cache.Main now supplies every root. There is no umbrella module.\n",
    )
    replace("Cache/Hashing.lean", "(extraRoots.insertMany (← roots)).toArray", "extraRoots.toArray")
    replace(
        "Cache/Main.lean",
        """  let mut roots : Std.HashMap Lean.Name FilePath ← parseArgs args
  if roots.isEmpty then do
    -- No arguments means to start from `Mathlib.lean`
    -- TODO: could change this to the default-target of a downstream project
    let mod := `Mathlib
    let sp := (← read).srcSearchPath
    let sourceFile ← Lean.findLean sp mod
    roots := roots.insert mod sourceFile""",
        """  -- Topology by Example changed the default roots to the vendored modules.
  let specs := args.map fun arg => if arg == "Mathlib" then "Mathlib.+" else arg
  let roots ← parseArgs (if specs.length < 2 then ["get", "Mathlib.+"] else specs)""",
    )
    replace(
        "Cache/Main.lean",
        """    -- Resolve the repo once (single git-remote probe) and thread it through the
    -- read path, the non-default-scope warning, and the missing-files hint below.
    let cliOverride? ← cacheFromOverride.get
    let (detectedRepo?, resolvedRepo) ← resolveRepo repo?""",
        """    -- This package lives in the downstream repository. Read upstream artifacts.
    let cliOverride? ← cacheFromOverride.get
    let detectedRepo? := some MATHLIBREPO
    let resolvedRepo := repo?.getD MATHLIBREPO""",
    )


def snapshot(files: dict[str, bytes]) -> dict:
    digest = hashlib.sha256()
    for name, content in sorted(files.items()):
        digest.update(name.encode() + b"\0" + hashlib.sha256(content).digest())
    return {
        "schema": 1,
        "repository": REPOSITORY,
        "commit": COMMIT,
        "modules": {
            lib: sum(p.startswith(f"{lib}/") and p.endswith(".lean") for p in files)
            for lib in LIBRARIES
        },
        "sha256": digest.hexdigest(),
    }


def installed(vendor: Path) -> dict[str, bytes]:
    """Check the existing subset before replacing or pruning any managed files."""
    if vendor.is_symlink():
        raise ValueError(f"refusing to manage a symlink at {vendor}")
    files = {}
    for folder, dirs, names in os.walk(vendor):
        dirs[:] = [d for d in dirs if d not in {".lake", ".cache"}]
        for name in dirs + names:
            if (Path(folder) / name).is_symlink():
                raise ValueError(f"unexpected symlink in {folder}: {name}")
        for name in names:
            if name != ".DS_Store":
                path = Path(folder) / name
                files[path.relative_to(vendor).as_posix()] = path.read_bytes()
    if files:
        stamp = json.loads(files.pop(SNAPSHOT, b"{}"))
        if snapshot(files) != stamp:
            raise ValueError(f"{vendor} differs from its recorded snapshot. Check local edits")
    return files


def check_packages(lean: Path, files: dict[str, bytes]) -> None:
    if (lean / "lean-toolchain").read_bytes() != files["lean-toolchain"]:
        raise ValueError("project and vendored Mathlib toolchains differ")
    expected = json.loads(files["lake-manifest.json"])["packages"]
    for directory in (lean, lean / "Textbooks"):
        main = directory == lean
        config = tomllib.loads((directory / "lakefile.toml").read_text(encoding="utf-8"))
        name, path = ("mathlib", "vendor/mathlib") if main else ("TopologyByExample", "..")
        if config["require"] != [{"name": name, "path": path}]:
            raise ValueError(f"{directory}: require {name} from {path}")
        manifest = json.loads((directory / "lake-manifest.json").read_bytes())
        shared_dir = ".lake/packages" if main else "../.lake/packages"
        if (manifest["packagesDir"] != shared_dir
                or config.get("packagesDir", ".lake/packages") != shared_dir):
            raise ValueError(f"{directory}: expected shared package directory {shared_dir}")
        packages = {p["name"]: p for p in manifest["packages"]}
        if len(packages) != len(manifest["packages"]):
            raise ValueError(f"{directory}: repeated package in manifest")
        local = {
            "name": "mathlib",
            "type": "path",
            "dir": "vendor/mathlib" if main else "../vendor/mathlib",
            "scope": "",
            "inherited": not main,
            "configFile": "lakefile.lean",
            "manifestFile": "lake-manifest.json",
        }
        if packages.get("mathlib") != local:
            raise ValueError(f"{directory}: manifest must use the shared, local Mathlib package")
        names = {p["name"] for p in expected} | {"mathlib"}
        if not main:
            names.add("TopologyByExample")
            if packages.get("TopologyByExample") != dict(
                local, name="TopologyByExample", dir="..", inherited=False, configFile="lakefile.toml"
            ):
                raise ValueError(f"{directory}: expected the parent package at '..'")
        if packages.keys() != names:
            raise ValueError(f"{directory}: unexpected or missing packages: {sorted(packages.keys() ^ names)}")
        for package in expected:
            if packages.get(package["name"]) != dict(package, inherited=True):
                raise ValueError(f"{directory}: dependency mismatch for {package['name']}")


def run(root: Path, source: Path | None, sync: bool) -> dict:
    lean = root / "lean"
    vendor = lean / "vendor/mathlib"
    current = installed(vendor)
    # A verified existing snapshot suffices to remove unused modules offline.
    selected = selection(root, source or vendor)
    if source is not None:
        files = {path: (source / path).read_bytes() for path in selected}
        verify_origin(source, files)
        adapt_package(files)
    else:
        files = {path: current[path] for path in selected}
    check_packages(lean, files)
    stamp = snapshot(files)
    if sync:
        for path, content in files.items():
            if current.get(path) != content:
                (vendor / path).parent.mkdir(parents=True, exist_ok=True)
                (vendor / path).write_bytes(content)
        for path in current.keys() - files.keys():
            (vendor / path).unlink()
        if current != files:
            (vendor / SNAPSHOT).write_text(json.dumps(stamp, indent=2) + "\n", encoding="utf-8")
    elif current != files:
        differences = sorted(
            p for p in current.keys() | files.keys() if current.get(p) != files.get(p)
        )
        raise ValueError(f"selection differs in {len(differences)} files, including {differences[:3]}")
    return stamp


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "command", choices=("check", "sync"),
        help="check the exact subset, or sync to prune it and add missing modules with --source",
    )
    parser.add_argument("--source", type=Path, help="local checkout of the pinned Mathlib revision")
    args = parser.parse_args()
    try:
        stamp = run(ROOT, args.source, args.command == "sync")
    except (KeyError, OSError, ValueError, subprocess.CalledProcessError) as exc:
        print(f"Mathlib {args.command} failed: {exc}", file=sys.stderr)
        return 1
    print(f"Mathlib {args.command} OK at {COMMIT}: {stamp['modules']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
