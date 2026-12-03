"""Byte-bound, freshly resolved dependency snapshots for study proof reuse.

``resolved_snapshot`` does not establish freshness or prove anything. Its caller
must run Lake's no-build/rehash readiness check first, bind the exact proof
compiler arguments, and compare snapshots before and after checking a proof.
The supported invocation is ``lake env lean`` with an explicitly supplied
LEAN_PATH, without additional --setup/--plugin/--load-dynlib arguments. A caller
adding such arguments must extend this contract to fingerprint their inputs.

The Lean companion parses headers and resolves modules using the pinned Lean
APIs. Python never guesses import syntax. All reported sources and compiler
artifacts are read afresh, including module-system companions, IR, native
libraries, build configurations, and the helper's own import closure. No mtime
or Lake .hash file substitutes for a content hash. Stat checks only detect a
file changing while it is read.
"""

from __future__ import annotations

import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess


FORMAT = 1
HELPER = Path(__file__).with_name("study_lean_imports.lean")
HELPER_ROOTS = ["Lean.Elab.ParseImportsFast", "Lean.Util.Path"]
_ROOT = re.compile(r"[A-Za-z_][A-Za-z0-9_']*(?:\.[A-Za-z_][A-Za-z0-9_']*)*\Z")
_COMPANIONS = (".olean", ".olean.server", ".olean.private", ".ir", ".ir.sig")
_LOADER_PATHS = ("LD_LIBRARY_PATH", "DYLD_LIBRARY_PATH", "DYLD_FALLBACK_LIBRARY_PATH")
_INJECTIONS = ("LD_PRELOAD", "DYLD_INSERT_LIBRARIES")


def _digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(",", ":"),
                                     ensure_ascii=False).encode()).hexdigest()


def _path(value, base):
    if not isinstance(value, str) or not value or "\0" in value:
        raise ValueError("invalid path in Lean environment")
    path = Path(value)
    return Path(os.path.abspath(path if path.is_absolute() else base / path))


def _stamp(info):
    return info.st_dev, info.st_ino, info.st_size, info.st_mtime_ns, info.st_ctime_ns


class _Files:
    """One snapshot's file bytes, with duplicate reads avoided only within it."""

    def __init__(self):
        self.records = {}
        self.stamps = {}

    def read(self, path, *, required=True, prefix=None, keep=False):
        path = Path(path)
        key = str(path)
        try:
            before = path.stat()
        except FileNotFoundError:
            if required or path.is_symlink():
                raise ValueError(f"missing environment file: {path}") from None
            if key in self.records and self.records[key]["sha256"] is not None:
                raise ValueError(f"environment file disappeared during snapshot: {path}")
            record = {"path": key, "resolved": None, "sha256": None, "size": None}
            self.records[key] = record
            self.stamps[key] = None
            return record, None
        if not stat.S_ISREG(before.st_mode):
            raise ValueError(f"environment file is not a regular file: {path}")
        resolved = str(path.resolve(strict=True))
        if key in self.records and not keep and prefix is None:
            if self.stamps[key] != (_stamp(before), resolved):
                raise ValueError(f"environment changed while snapshotting: {path}")
            return self.records[key], None
        digest = hashlib.sha256()
        chunks = [] if keep else None
        with path.open("rb") as stream:
            if prefix is not None:
                head = stream.read(len(prefix))
                if head != prefix:
                    raise ValueError(f"source header changed after Lean parsed it: {path}")
                digest.update(head)
                if chunks is not None:
                    chunks.append(head)
            while chunk := stream.read(1024 * 1024):
                digest.update(chunk)
                if chunks is not None:
                    chunks.append(chunk)
            if _stamp(os.fstat(stream.fileno())) != _stamp(before):
                raise ValueError(f"environment changed while reading: {path}")
        if _stamp(path.stat()) != _stamp(before) or str(path.resolve(strict=True)) != resolved:
            raise ValueError(f"environment changed while snapshotting: {path}")
        record = {"path": key, "resolved": resolved, "sha256": digest.hexdigest(),
                  "size": before.st_size}
        if key in self.records and self.records[key] != record:
            raise ValueError(f"environment changed while snapshotting: {path}")
        self.records[key] = record
        self.stamps[key] = (_stamp(before), resolved)
        return record, b"".join(chunks) if chunks is not None else None

    def finish(self):
        for name, expected in self.stamps.items():
            path = Path(name)
            if expected is None:
                if path.exists() or path.is_symlink():
                    raise ValueError(f"environment file appeared during snapshot: {path}")
            elif not path.exists() or (_stamp(path.stat()), str(path.resolve())) != expected:
                raise ValueError(f"environment changed during snapshot: {path}")


def _unique_resolution(name, selected, candidates, lean_dir):
    if not isinstance(candidates, list) or not candidates:
        raise ValueError(f"missing resolution candidates for {name}")
    selected = _path(selected, lean_dir)
    try:
        real = selected.resolve(strict=True)
        choices = {_path(p, lean_dir).resolve(strict=True) for p in candidates}
    except OSError as exc:
        raise ValueError(f"missing resolved import {name}: {exc}") from exc
    if choices != {real}:
        raise ValueError(f"ambiguous resolution for {name}: {sorted(map(str, choices))}")
    return selected


def _imports(header):
    if not isinstance(header, dict) or set(header) != {"isModule", "imports"}:
        raise ValueError("invalid Lean module header")
    if type(header["isModule"]) is not bool or not isinstance(header["imports"], list):
        raise ValueError("invalid Lean module header")
    for imp in header["imports"]:
        if (not isinstance(imp, dict)
                or set(imp) != {"module", "isMeta", "isExported", "importAll"}
                or not isinstance(imp["module"], str) or not imp["module"]
                or any(type(imp[k]) is not bool for k in ("isMeta", "isExported", "importAll"))):
            raise ValueError("invalid Lean import metadata")
    return header["imports"]


def _json_file(files, path, *, required=True):
    record, data = files.read(path, required=required, keep=True)
    if data is None:
        return record, None
    try:
        value = json.loads(data)
    except (ValueError, UnicodeError) as exc:
        raise ValueError(f"invalid JSON environment file: {path}") from exc
    if not isinstance(value, dict):
        raise ValueError(f"expected JSON object in environment file: {path}")
    return record, value


def _configurations(files, lean_dir):
    """Bind Lake's manifest-selected configs, including local/path dependencies."""
    records = []
    records.append(files.read(lean_dir / "lean-toolchain")[0])
    record, manifest = _json_file(files, lean_dir / "lake-manifest.json")
    records.append(record)
    if not isinstance(manifest.get("packages"), list):
        raise ValueError("Lake manifest has no package array")
    packages = [(lean_dir, None, "lake-manifest.json")]
    package_dir = _path(manifest.get("packagesDir", ".lake/packages"), lean_dir)
    for package in manifest["packages"]:
        if not isinstance(package, dict) or not isinstance(package.get("name"), str):
            raise ValueError("invalid Lake package record")
        if package.get("type") == "git":
            directory = package_dir / package["name"]
            if package.get("subDir"):
                directory = _path(package["subDir"], directory)
        elif package.get("type") == "path":
            directory = _path(package.get("dir"), lean_dir)
        else:
            raise ValueError(f"unsupported Lake dependency type: {package.get('type')}")
        packages.append((directory, package.get("configFile", "lakefile.lean"),
                         package.get("manifestFile")))
    for directory, config, manifest_name in packages:
        # Bind absence too: adding a Lean config can change selection over TOML.
        configs = [files.read(directory / name, required=False)[0]
                   for name in ("lakefile.lean", "lakefile.toml")]
        if config is None and not any(c["sha256"] for c in configs):
            raise ValueError(f"no Lake configuration: {directory}")
        records.extend(configs)
        if config is not None:
            records.append(files.read(_path(config, directory))[0])
        if manifest_name:
            records.append(files.read(_path(manifest_name, directory), required=False)[0])
        if directory != lean_dir:
            records.append(files.read(directory / "lean-toolchain", required=False)[0])
        # Lean lakefiles are executable configuration. Bind their compiled cache
        # as well as the source; otherwise a changed cache could change options.
        cache = directory / ".lake" / "config"
        if cache.is_dir():
            for path in sorted(cache.rglob("*")):
                if path.is_file() and any(str(path).endswith(s) for s in _COMPANIONS):
                    records.append(files.read(path)[0])
    return sorted({r["path"]: r for r in records}.values(), key=lambda r: r["path"])


def _native_files(directories):
    result = set()
    for directory in directories:
        if not directory.exists():
            continue
        if not directory.is_dir():
            raise ValueError(f"native search path is not a directory: {directory}")
        # os.walk does not follow directory symlinks. Fail instead of silently
        # missing libraries below one; file symlinks are hashed by their target.
        for parent, dirs, names in os.walk(directory):
            for name in dirs:
                path = Path(parent) / name
                if path.is_symlink():
                    raise ValueError(f"unsupported symlinked native directory: {path}")
            for name in names:
                if name.endswith((".dylib", ".dll", ".so")) or ".so." in name:
                    result.add(Path(parent) / name)
    return result


def _native(files, payload, lean_dir, setups):
    sysroot = _path(payload["sysroot"], lean_dir)
    env = payload["environment"]
    directories = {sysroot / "lib"}
    for key in _LOADER_PATHS:
        if env.get(key):
            parts = env[key].split(os.pathsep)
            if any(not p for p in parts):
                raise ValueError(f"empty component in {key}")
            directories.update(_path(p, lean_dir) for p in parts)
    explicit = set()
    for key in _INJECTIONS:
        if env.get(key):
            for value in re.split(r"[:\s]+", env[key]):
                if not value or not Path(value).is_absolute():
                    raise ValueError(f"unresolved native injection in {key}")
                explicit.add(_path(value, lean_dir))
    for setup in setups:
        for key in ("plugins", "dynlibs"):
            values = setup.get(key, [])
            if not isinstance(values, list) or any(not isinstance(v, str) for v in values):
                raise ValueError(f"invalid native {key} in module setup")
            explicit.update(_path(v, lean_dir) for v in values)
    found = _native_files(directories)
    records = [files.read(path)[0] for path in sorted(found | explicit)]
    if _native_files(directories) != found:
        raise ValueError("native library set changed during snapshot")
    return {"directories": [{"path": str(p), "exists": p.exists(),
                             "resolved": str(p.resolve())} for p in sorted(directories)],
            "files": records}


def resolved_snapshot(lean_dir, roots, lean_path, runner=None):
    """Return a JSON-serializable snapshot, with its canonical ``sha256`` field.

    Roots are ordered module names from the generated import plan. ``lean_path``
    is the exact string obtained from the caller's current ``lake env``. The
    optional runner has the ``subprocess.run`` signature and is the sole test
    seam; real operation always executes the Lean parser. Missing/ambiguous
    sources, incomplete artifacts, malformed resolver output and concurrent
    changes raise ValueError. The supplied path is checked against the helper's
    actual environment, rather than accepted as an unobserved cache-key label.
    """
    lean_dir = Path(lean_dir).resolve(strict=True)
    roots = list(roots)
    if any(not isinstance(r, str) or not _ROOT.fullmatch(r) for r in roots):
        raise ValueError("invalid root module name")
    if not isinstance(lean_path, str) or not lean_path or any(not p for p in lean_path.split(os.pathsep)):
        raise ValueError("LEAN_PATH must be a nonempty explicit search path")
    runner = runner or subprocess.run
    files = _Files()
    # subprocess changes cwd before resolving PATH. Normalize its relative (or
    # empty) entries against that same directory, then execute the exact path
    # we fingerprint. Preserve the symlink basename: elan dispatches on argv[0].
    launch_path = os.pathsep.join(str(_path(p or ".", lean_dir))
                                  for p in os.environ.get("PATH", os.defpath).split(os.pathsep))
    launcher = shutil.which("lake", path=launch_path)
    if launcher is None:
        raise ValueError("cannot find the Lake launcher on PATH")
    launcher_record = files.read(_path(launcher, lean_dir))[0]
    helpers = [files.read(Path(__file__).resolve())[0], files.read(HELPER.resolve())[0]]
    configs = _configurations(files, lean_dir)
    command = [launcher, "env", "env", f"LEAN_PATH={lean_path}", "lean", "--run", str(HELPER), *roots]
    proc = runner(command, cwd=lean_dir, capture_output=True, text=True, check=False)
    if proc.returncode:
        raise ValueError("Lean dependency resolver failed: " + proc.stdout + proc.stderr)
    try:
        payload = json.loads(proc.stdout)
    except (ValueError, TypeError) as exc:
        raise ValueError("Lean dependency resolver did not return JSON") from exc
    if (not isinstance(payload, dict) or payload.get("format") != 1
            or payload.get("roots") != roots or payload.get("helperRoots") != HELPER_ROOTS
            or not isinstance(payload.get("modules"), list)
            or not isinstance(payload.get("environment"), dict)):
        raise ValueError("invalid Lean dependency resolver response")
    if payload["environment"].get("LEAN_PATH") != lean_path:
        raise ValueError("Lean resolver used a different LEAN_PATH")
    for key in ("searchPath", "sourcePath"):
        if not isinstance(payload.get(key), list) or not payload[key]:
            raise ValueError(f"missing Lean {key}")
    compiler = _path(payload.get("compiler"), lean_dir)
    sysroot = _path(payload.get("sysroot"), lean_dir)
    if compiler.resolve() != (sysroot / "bin" / "lean").resolve():
        raise ValueError("compiler is outside its reported toolchain")
    toolchain = [launcher_record, files.read(compiler)[0], files.read(sysroot / "bin" / "lake")[0]]
    modules = {}
    setups = []
    for mod in payload["modules"]:
        if not isinstance(mod, dict) or not isinstance(mod.get("name"), str):
            raise ValueError("invalid resolved Lean module")
        name = mod["name"]
        if name in modules:
            raise ValueError(f"duplicate resolved module: {name}")
        imports = _imports(mod.get("header"))
        source = _unique_resolution(name, mod.get("source"), mod.get("sourceCandidates"), lean_dir)
        olean = _unique_resolution(name, mod.get("olean"), mod.get("oleanCandidates"), lean_dir)
        if source.suffix != ".lean" or olean.suffix != ".olean":
            raise ValueError(f"invalid source/artifact extension for {name}")
        if not isinstance(mod.get("sourceHeader"), str) or type(mod.get("sourceSize")) is not int:
            raise ValueError(f"missing parsed source prefix for {name}")
        src = files.read(source, prefix=mod["sourceHeader"].encode())[0]
        if src["size"] != mod["sourceSize"]:
            raise ValueError(f"source size changed after Lean parsed it: {source}")
        artifacts = {}
        for suffix in _COMPANIONS:
            required = suffix == ".olean" or (mod["header"]["isModule"] and suffix.startswith(".olean."))
            artifacts[suffix] = files.read(olean.with_suffix(suffix), required=required)[0]
        if bool(artifacts[".ir"]["sha256"]) != bool(artifacts[".ir.sig"]["sha256"]):
            raise ValueError(f"incomplete IR companions for {name}")
        setup_record = None
        # Lake's standard artifact layout. A custom layout is still fully bound
        # by source/config/artifact bytes, but has no inferred setup sidecar.
        marker = ("lib", "lean")
        parts = olean.parts
        indices = [i for i in range(len(parts) - 1) if parts[i:i + 2] == marker]
        if indices and ".lake" in parts[:indices[-1]]:
            i = indices[-1]
            setup_path = Path(*parts[:i], "ir", *parts[i + 2:]).with_suffix(".setup.json")
            setup_record, setup = _json_file(files, setup_path, required=False)
            if setup is not None:
                if setup.get("name") != name:
                    raise ValueError(f"module setup names a different module: {name}")
                setups.append(setup)
        modules[name] = {"name": name, "source": src, "header": mod["header"],
                         "artifacts": artifacts, "setup": setup_record}
    pending = list(roots) + HELPER_ROOTS
    reachable = set()
    while pending:
        name = pending.pop()
        if name in reachable:
            continue
        if name not in modules:
            raise ValueError(f"missing transitive import: {name}")
        reachable.add(name)
        pending.extend(imp["module"] for imp in modules[name]["header"]["imports"])
    if reachable != modules.keys():
        raise ValueError("resolver returned modules outside the transitive closure")
    native = _native(files, payload, lean_dir, setups)
    files.finish()
    snapshot = {"format": FORMAT, "lean_dir": str(lean_dir), "roots": roots,
                "helper_roots": HELPER_ROOTS, "helpers": helpers, "toolchain": toolchain,
                "environment": payload["environment"], "lean_path": lean_path,
                "search_path": [str(_path(p, lean_dir)) for p in payload["searchPath"]],
                "source_path": [str(_path(p, lean_dir)) for p in payload["sourcePath"]],
                "configurations": configs, "native": native,
                "modules": [modules[name] for name in sorted(modules)]}
    return {**snapshot, "sha256": _digest(snapshot)}


def project_snapshot(snapshot, roots):
    """Select a dependency closure from an already freshly resolved union.

    This only saves duplicate byte reads within one verifier operation. It is
    not a freshness check: never use a saved snapshot instead of a fresh union
    resolution. Global configuration, native, compiler and search-path records
    are retained conservatively, even if some were contributed by other roots.
    """
    roots = list(roots)
    if any(not isinstance(r, str) or not _ROOT.fullmatch(r) for r in roots):
        raise ValueError("invalid projection root module name")
    if (not isinstance(snapshot, dict) or snapshot.get("format") != FORMAT
            or snapshot.get("helper_roots") != HELPER_ROOTS
            or snapshot.get("sha256") != _digest({k: v for k, v in snapshot.items() if k != "sha256"})):
        raise ValueError("invalid dependency snapshot for projection")
    records = snapshot.get("modules")
    if not isinstance(records, list):
        raise ValueError("invalid snapshot module records")
    modules = {}
    for record in records:
        if not isinstance(record, dict) or not isinstance(record.get("name"), str):
            raise ValueError("invalid snapshot module record")
        if record["name"] in modules:
            raise ValueError("duplicate snapshot module")
        _imports(record.get("header"))
        modules[record["name"]] = record
    pending = roots + HELPER_ROOTS
    reachable = set()
    while pending:
        name = pending.pop()
        if name in reachable:
            continue
        if name not in modules:
            raise ValueError(f"missing projection root or transitive import: {name}")
        reachable.add(name)
        pending.extend(imp["module"] for imp in modules[name]["header"]["imports"])
    # A JSON round trip gives the caller an independent value, not mutable
    # references into the union snapshot that could corrupt a second projection.
    result = json.loads(json.dumps({**snapshot, "roots": roots,
        "modules": [modules[name] for name in sorted(reachable)]}))
    result.pop("sha256")
    return {**result, "sha256": _digest(result)}
