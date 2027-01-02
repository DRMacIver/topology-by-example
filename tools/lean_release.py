"""Package, publish, and restore prebuilt Lean subsystem archives via GitHub Releases.

Used by `.github/workflows/lean-release.yml` to publish Linux x86_64 dependencies and
subsystem-split `lean/.lake/build` archives from green `Checks` builds on `main`, and by
`tools/lean_cache.py seed` when no compatible local worktree exists (e.g. cloud VMs).

Subsystems partitioned from `lean/.lake/build`:
  - `core`: shared library (`Spaces`, `Theorems`, `Operators`, `Slices`, `Cardinals`,
    `Axioms`, `ForbiddenTriples`, `Foundations`, `Core`, `LintGuard`, `bin/`, traces, etc.)
  - `forcing`: `TopologyByExample.Forcing.*`
  - `open-problems`: `TopologyByExample.OpenProblems` and `TopologyByExample.OpenProblems.*`
  - `external-libs`: non-`TopologyByExample` Lean libraries in `lean/lakefile.toml`
    (`Moise`/`DifferentialGeometry`, `ComplexDynamics`, `Vaught`, `HilbertSmith`, `Farhangi`, `OAI`)

Any compressed subsystem archive larger than `chunk_bytes` (default 1500 MiB, safely under
GitHub Releases' 2 GiB per-asset limit) is split into sequential `.part-00`, `.part-01`, ...
chunks and verified by SHA-256 on restore.

Stdlib-only (Python 3.12+) so both CI workflows and fresh cloud sandboxes can run it before
installing Python packages.
"""

from __future__ import annotations

import argparse
from collections import deque
from collections.abc import Collection, Sequence
from datetime import datetime, timezone
import hashlib
import json
import lzma
import os
from pathlib import Path, PurePosixPath
import platform
import re
import shutil
import subprocess
import sys
import tempfile
import time
import tomllib
import urllib.error
import urllib.parse
import urllib.request

DEFAULT_REPO = "DRMacIver/topology-by-example"
DEFAULT_CHUNK_BYTES = 1500 * 1024 * 1024  # 1500 MiB (< 2 GiB GitHub release asset cap)
SUBSYSTEMS = ("core", "forcing", "open-problems", "external-libs")
DEPS_TAG_PREFIX = "lean-deps-linux-x64-"
BUILD_TAG_PREFIX = "lean-build-linux-x64-"
BUILD_JOB_NAME = "Lean (lake build --wfail, lake lint)"
SEED_RECEIPT_NAME = ".release-seed.json"
USER_AGENT = "topology-by-example-lean-release"

IMPORT_LINE_RE = re.compile(
    rb"^\s*(?:public\s+|meta\s+)*import\s+(?:all\s+)?([A-Za-z0-9_.]+)"
)
SHA_FROM_CACHE_KEY_RE = re.compile(r"-([0-9a-f]{40})(?:-[^-]+)*(?:-clean)?$")
OVERRIDES_SECTION_RE = re.compile(r"(?ms)^\[overrides\]\s*\n.*?(?=^\[|\Z)")


def warn(message: str) -> None:
    print(f"lean_release: {message}", file=sys.stderr)


def git_output(*args: str, cwd: Path, check: bool = True) -> subprocess.CompletedProcess[bytes]:
    return subprocess.run(
        ["git", "--no-optional-locks", *args],
        cwd=cwd,
        check=check,
        capture_output=True,
    )


def infer_repo(root: Path) -> str:
    env_repo = os.environ.get("GITHUB_REPOSITORY")
    if env_repo:
        return env_repo
    try:
        url = git_output("remote", "get-url", "origin", cwd=root).stdout.decode("utf-8", "replace").strip()
    except subprocess.CalledProcessError:
        return DEFAULT_REPO
    m = re.search(r"github\.com[:/]([^/]+/[^/]+?)(?:\.git)?/?$", url)
    return m.group(1) if m else DEFAULT_REPO


def toolchain_dir_name(toolchain_text: str) -> str:
    """Map `lean-toolchain` text (e.g. `leanprover/lean4:v4.37.0-rc1`) to elan's dir name."""
    return toolchain_text.strip().replace("/", "--").replace(":", "---")


def _read_input_bytes(lean_dir: Path, rel_posix: str, *, git_rev: str | None = None) -> bytes | None:
    if git_rev is None:
        path = lean_dir / rel_posix
        return path.read_bytes() if path.is_file() else None
    proc = git_output("show", f"{git_rev}:lean/{rel_posix}", cwd=lean_dir.parent, check=False)
    if proc.returncode != 0:
        return None
    return proc.stdout


def compute_hashes(lean_dir: Path, *, git_rev: str | None = None) -> tuple[str, str]:
    """Return ``(deps_hash, build_prefix)`` SHA-256 hex digests for pinned inputs."""
    deps_files = ["lean-toolchain", "lake-manifest.json", "vendor/mathlib/snapshot.json"]
    build_files = ["lean-toolchain", "lake-manifest.json", "lakefile.toml", "vendor/mathlib/snapshot.json"]

    def _digest(files: list[str]) -> str:
        h = hashlib.sha256()
        for rel in files:
            raw = _read_input_bytes(lean_dir, rel, git_rev=git_rev)
            if raw is None:
                if rel == "vendor/mathlib/snapshot.json":
                    continue
                raise FileNotFoundError(f"Missing required Lean input: lean/{rel}")
            h.update(rel.encode("utf-8"))
            h.update(b"\0")
            h.update(raw)
            h.update(b"\0")
        return h.hexdigest()

    return _digest(deps_files), _digest(build_files)


def _load_lake_libs(lean_dir: Path) -> list[dict]:
    cfg = tomllib.loads((lean_dir / "lakefile.toml").read_text(encoding="utf-8"))
    return list(cfg.get("lean_lib", []))


def discover_external_roots(lean_dir: Path) -> set[str]:
    """Return top-level module/directory roots for non-`TopologyByExample` Lean libraries."""
    roots: set[str] = set()
    skip_dirs = {"Wip", "Textbooks", "vendor", "TopologyByExample", "LintGuard"}
    for lib in _load_lake_libs(lean_dir):
        name = lib.get("name", "")
        if not name or name == "TopologyByExample":
            continue
        roots.add(name)
        for glob in lib.get("globs") or ():
            top = glob.split(".", 1)[0]
            if top and top not in skip_dirs:
                roots.add(top)
        src_rel = lib.get("srcDir", ".")
        if src_rel != ".":
            sd = lean_dir / src_rel
            if sd.is_dir():
                for entry in sd.iterdir():
                    if entry.name.startswith(".") or entry.name in skip_dirs:
                        continue
                    if entry.is_dir():
                        roots.add(entry.name)
                    elif entry.name.endswith(".lean"):
                        roots.add(entry.name[:-5])
    return roots


def classify_module(mod: str, external_roots: Collection[str]) -> str:
    """Assign a Lean module name to its release subsystem."""
    if mod == "TopologyByExample.OpenProblems" or mod.startswith("TopologyByExample.OpenProblems."):
        return "open-problems"
    if mod == "TopologyByExample.Forcing" or mod.startswith("TopologyByExample.Forcing."):
        return "forcing"
    top = mod.split(".", 1)[0]
    if top in external_roots:
        return "external-libs"
    return "core"


def classify_build_path(rel_posix: str, external_roots: Collection[str]) -> str | None:
    """Assign a path relative to `lean/.lake/build` to its subsystem (or `None` to skip)."""
    if rel_posix.endswith(".setup.json") or rel_posix == "_ci_speeds" or rel_posix.startswith("_ci_speeds/"):
        return None
    parts = PurePosixPath(rel_posix).parts
    if len(parts) >= 3 and parts[:2] == ("lib", "lean"):
        mod_parts = parts[2:]
    elif len(parts) >= 2 and parts[0] == "ir":
        mod_parts = parts[1:]
    else:
        return "core"

    if mod_parts[0] == "TopologyByExample" and len(mod_parts) >= 2:
        sub = mod_parts[1].split(".", 1)[0]
        if sub == "OpenProblems":
            return "open-problems"
        if sub == "Forcing":
            return "forcing"
        return "core"
    top = mod_parts[0].split(".", 1)[0]
    if top in external_roots:
        return "external-libs"
    return "core"


def _scan_header_imports(raw: bytes) -> set[str]:
    ds: set[str] = set()
    in_block = 0
    for line in raw.splitlines():
        st = line.strip()
        if not st:
            continue
        if in_block:
            in_block += st.count(b"/-") - st.count(b"-/")
            if in_block < 0:
                in_block = 0
            continue
        if st.startswith(b"--"):
            continue
        if st.startswith(b"/-"):
            in_block = st.count(b"/-") - st.count(b"-/")
            if in_block < 0:
                in_block = 0
            continue
        kw = st.split(b"--", 1)[0].rstrip()
        if kw in (b"module", b"prelude"):
            continue
        m = IMPORT_LINE_RE.match(line)
        if m:
            ds.add(m.group(1).decode("ascii"))
            continue
        break
    return ds


def _src_dirs(lean_dir: Path) -> list[Path]:
    dirs: list[Path] = []
    seen: set[Path] = set()
    for lib in _load_lake_libs(lean_dir):
        sd = (lean_dir / lib.get("srcDir", ".")).resolve()
        if sd not in seen and sd.is_dir():
            seen.add(sd)
            dirs.append(sd)
    root_res = lean_dir.resolve()
    if root_res not in seen:
        dirs.append(root_res)
    return dirs


def _resolve_target(
    lean_dir: Path,
    src_dirs: list[Path],
    target: str,
) -> tuple[str, Path]:
    """Resolve a module name or file path to `(module_name, lean_file_path)`."""
    cand_paths = [
        Path(target),
        lean_dir.parent / target,
        lean_dir / target,
    ]
    for cand in cand_paths:
        if cand.is_file() and cand.suffix == ".lean":
            resolved = cand.resolve()
            for sd in src_dirs:
                try:
                    rel = resolved.relative_to(sd)
                except ValueError:
                    continue
                mod = ".".join((*rel.parts[:-1], rel.stem))
                return mod, resolved
            return resolved.stem, resolved

    mod = target[:-5].replace("/", ".").replace("\\", ".") if target.endswith(".lean") else target
    rel_lean = Path(*mod.split(".")).with_suffix(".lean")
    for sd in src_dirs:
        p = sd / rel_lean
        if p.is_file():
            return mod, p.resolve()
    raise FileNotFoundError(f"Could not find Lean target module or file: {target}")


def select_subsystems_for_targets(
    lean_dir: Path,
    targets: Sequence[str],
) -> tuple[list[str], dict[str, int]]:
    """Lazily traverse local imports from `targets` and return minimal needed subsystems."""
    src_dirs = _src_dirs(lean_dir)
    external_roots = discover_external_roots(lean_dir)
    queue: deque[tuple[str, Path]] = deque()
    visited: set[str] = set()

    for target in targets:
        mod, path = _resolve_target(lean_dir, src_dirs, target)
        if mod not in visited:
            visited.add(mod)
            queue.append((mod, path))

    counts: dict[str, int] = {s: 0 for s in SUBSYSTEMS}
    mod_cache: dict[str, Path | None] = {}

    def _find_mod(mod_name: str) -> Path | None:
        if mod_name in mod_cache:
            return mod_cache[mod_name]
        rel = Path(*mod_name.split(".")).with_suffix(".lean")
        for sd in src_dirs:
            cand = sd / rel
            if cand.is_file():
                mod_cache[mod_name] = cand
                return cand
        mod_cache[mod_name] = None
        return None

    while queue:
        mod, path = queue.popleft()
        subsys = classify_module(mod, external_roots)
        counts[subsys] += 1
        for imp in _scan_header_imports(path.read_bytes()):
            if imp in visited:
                continue
            imp_path = _find_mod(imp)
            if imp_path is not None:
                visited.add(imp)
                queue.append((imp, imp_path))

    selected = ["core"] + [s for s in SUBSYSTEMS if s != "core" and counts[s] > 0]
    return selected, {k: v for k, v in counts.items() if v > 0}


def parse_subsystems_arg(values: Sequence[str] | None) -> list[str]:
    if not values:
        return list(SUBSYSTEMS)
    requested: list[str] = []
    for item in values:
        for part in item.split(","):
            name = part.strip()
            if not name:
                continue
            if name == "all":
                return list(SUBSYSTEMS)
            if name not in SUBSYSTEMS:
                raise ValueError(
                    f"Unknown subsystem {name!r}; expected one of {', '.join(SUBSYSTEMS)}, or all"
                )
            if name not in requested:
                requested.append(name)
    if "core" not in requested:
        requested.insert(0, "core")
    return [s for s in SUBSYSTEMS if s in requested]


def sanitize_elan_settings(raw_text: str) -> str:
    cleaned = OVERRIDES_SECTION_RE.sub("", raw_text).strip()
    if not cleaned:
        return 'version = "12"\n'
    return cleaned + "\n"


def _collect_relative_files(root: Path, *, exclude_top: Collection[str] = ()) -> list[str]:
    rel_paths: list[str] = []
    for dirpath, dirnames, filenames in os.walk(root, followlinks=False):
        rel_dir = Path(dirpath).relative_to(root)
        if rel_dir == Path(".") and exclude_top:
            dirnames[:] = [d for d in sorted(dirnames) if d not in exclude_top]
        else:
            dirnames.sort()
        # Keep symlinks to directories as entries if any exist.
        kept_dirs: list[str] = []
        for d in dirnames:
            full = Path(dirpath) / d
            if full.is_symlink():
                rel_paths.append((rel_dir / d).as_posix() if rel_dir != Path(".") else d)
            else:
                kept_dirs.append(d)
        dirnames[:] = kept_dirs
        for fname in sorted(filenames):
            if rel_dir == Path(".") and fname in exclude_top:
                continue
            rel = (rel_dir / fname).as_posix() if rel_dir != Path(".") else fname
            rel_paths.append(rel)
    return rel_paths


def _pack_paths_chunked(
    base_dir: Path,
    rel_paths: Sequence[str],
    out_dir: Path,
    stem_name: str,
    *,
    chunk_bytes: int = DEFAULT_CHUNK_BYTES,
    level: int = 2,
    extra_excludes: Sequence[str] = (),
) -> tuple[list[dict], int]:
    """Archive `rel_paths` under `base_dir` into `.tar.xz` chunks <= `chunk_bytes`."""
    if chunk_bytes < 1:
        raise ValueError("chunk_bytes must be positive")
    out_dir.mkdir(parents=True, exist_ok=True)
    for stale in out_dir.glob(f"{stem_name}*"):
        stale.unlink()

    uncompressed_bytes = 0
    for rel in rel_paths:
        try:
            st = (base_dir / rel).lstat()
            if not (os.path.stat.S_ISLNK(st.st_mode)):
                uncompressed_bytes += st.st_size
        except OSError:
            pass

    tar_cmd = ["tar", "-C", str(base_dir), "--no-recursion", "--null", "-T", "-"]
    for exc in extra_excludes:
        tar_cmd.extend(["--exclude", exc])
    tar_cmd.extend(["-cf", "-"])

    tar_proc = subprocess.Popen(
        tar_cmd,
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )

    use_xz_cli = shutil.which("xz") is not None
    xz_proc = None
    if use_xz_cli:
        xz_proc = subprocess.Popen(
            ["xz", "-T0", f"-{level}", "-c"],
            stdin=tar_proc.stdout,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
        )
        assert tar_proc.stdout is not None
        tar_proc.stdout.close()

    assert tar_proc.stdin is not None
    tar_input = "\0".join(rel_paths).encode("utf-8") + (b"\0" if rel_paths else b"")

    def _feed_tar() -> None:
        assert tar_proc.stdin is not None
        try:
            tar_proc.stdin.write(tar_input)
        finally:
            tar_proc.stdin.close()

    import threading

    writer = threading.Thread(target=_feed_tar, daemon=True)
    writer.start()

    parts: list[dict] = []
    part_idx = 0
    cur_bytes = 0
    cur_hash = hashlib.sha256()
    cur_path = out_dir / f"{stem_name}.part-{part_idx:02d}"
    cur_file = cur_path.open("wb")

    def _rotate_part() -> None:
        nonlocal part_idx, cur_bytes, cur_hash, cur_path, cur_file
        cur_file.close()
        parts.append({"name": cur_path.name, "size": cur_bytes, "sha256": cur_hash.hexdigest()})
        part_idx += 1
        cur_bytes = 0
        cur_hash = hashlib.sha256()
        cur_path = out_dir / f"{stem_name}.part-{part_idx:02d}"
        cur_file = cur_path.open("wb")

    def _write_compressed(buf: bytes) -> None:
        nonlocal cur_bytes
        view = memoryview(buf)
        offset = 0
        while offset < len(view):
            if cur_bytes >= chunk_bytes:
                _rotate_part()
            take = min(len(view) - offset, chunk_bytes - cur_bytes)
            slice_bytes = bytes(view[offset : offset + take])
            cur_file.write(slice_bytes)
            cur_hash.update(slice_bytes)
            cur_bytes += take
            offset += take

    try:
        if xz_proc is not None:
            assert xz_proc.stdout is not None
            while True:
                chunk = xz_proc.stdout.read(1024 * 1024)
                if not chunk:
                    break
                _write_compressed(chunk)
            xz_stderr = xz_proc.stderr.read() if xz_proc.stderr else b""
            xz_rc = xz_proc.wait()
        else:
            comp = lzma.LZMACompressor(preset=level)
            assert tar_proc.stdout is not None
            while True:
                chunk = tar_proc.stdout.read(1024 * 1024)
                if not chunk:
                    break
                out_buf = comp.compress(chunk)
                if out_buf:
                    _write_compressed(out_buf)
            tail = comp.flush()
            if tail:
                _write_compressed(tail)
            xz_stderr = b""
            xz_rc = 0
        writer.join()
        tar_stderr = tar_proc.stderr.read() if tar_proc.stderr else b""
        tar_rc = tar_proc.wait()
    except BaseException:
        cur_file.close()
        raise

    cur_file.close()
    if cur_bytes > 0 or not parts:
        parts.append({"name": cur_path.name, "size": cur_bytes, "sha256": cur_hash.hexdigest()})
    else:
        cur_path.unlink(missing_ok=True)

    if tar_rc != 0 or xz_rc != 0:
        raise RuntimeError(
            f"Packing {stem_name} failed (tar={tar_rc}: {tar_stderr.decode('utf-8', 'replace')}, "
            f"xz={xz_rc}: {xz_stderr.decode('utf-8', 'replace')})"
        )

    if len(parts) == 1:
        single_path = out_dir / stem_name
        (out_dir / parts[0]["name"]).rename(single_path)
        parts[0]["name"] = stem_name

    return parts, uncompressed_bytes


def pack_deps(
    lean_dir: Path,
    elan_home: Path,
    out_dir: Path,
    *,
    chunk_bytes: int = DEFAULT_CHUNK_BYTES,
    level: int = 2,
) -> dict:
    """Pack toolchain, Lake packages, and optional vendored Mathlib cache into `out_dir`."""
    deps_hash, _ = compute_hashes(lean_dir)
    toolchain = (lean_dir / "lean-toolchain").read_text(encoding="utf-8").strip()
    out_dir.mkdir(parents=True, exist_ok=True)
    components: dict[str, dict] = {}

    if elan_home.is_dir():
        elan_files = _collect_relative_files(
            elan_home, exclude_top=("settings.toml", "tmp", "downloads", "update-hashes")
        )
        parts, raw_bytes = _pack_paths_chunked(
            elan_home, elan_files, out_dir, "deps-elan.tar.xz", chunk_bytes=chunk_bytes, level=level
        )
        components["elan"] = {
            "files": len(elan_files),
            "uncompressed_bytes": raw_bytes,
            "compressed_bytes": sum(p["size"] for p in parts),
            "target": "elan_home",
            "parts": parts,
        }

    packages_dir = lean_dir / ".lake/packages"
    if packages_dir.is_dir() and any(packages_dir.iterdir()):
        pkg_files = [f".lake/packages/{rel}" for rel in _collect_relative_files(packages_dir)]
        parts, raw_bytes = _pack_paths_chunked(
            lean_dir, pkg_files, out_dir, "deps-packages.tar.xz", chunk_bytes=chunk_bytes, level=level
        )
        components["packages"] = {
            "files": len(pkg_files),
            "uncompressed_bytes": raw_bytes,
            "compressed_bytes": sum(p["size"] for p in parts),
            "target": "lean_dir",
            "parts": parts,
        }

    mathlib_lake = lean_dir / "vendor/mathlib/.lake"
    if mathlib_lake.is_dir() and any(mathlib_lake.iterdir()):
        mathlib_files = [
            f"vendor/mathlib/.lake/{rel}"
            for rel in _collect_relative_files(mathlib_lake)
            if rel != "build/bin/cache"
        ]
        if mathlib_files:
            parts, raw_bytes = _pack_paths_chunked(
                lean_dir, mathlib_files, out_dir, "deps-mathlib.tar.xz", chunk_bytes=chunk_bytes, level=level
            )
            components["mathlib"] = {
                "files": len(mathlib_files),
                "uncompressed_bytes": raw_bytes,
                "compressed_bytes": sum(p["size"] for p in parts),
                "target": "lean_dir",
                "parts": parts,
            }

    manifest = {
        "schema": 1,
        "platform": "Linux-X64",
        "deps_hash": deps_hash,
        "toolchain": toolchain,
        "toolchain_dir": toolchain_dir_name(toolchain),
        "created_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "components": components,
    }
    (out_dir / "deps-manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    return manifest


def pack_build(
    lean_dir: Path,
    out_dir: Path,
    *,
    commit: str,
    deps_tag: str,
    cache_key: str = "",
    chunk_bytes: int = DEFAULT_CHUNK_BYTES,
    level: int = 2,
) -> dict:
    """Partition `lean/.lake/build` into subsystem tarballs and write `manifest.json`."""
    build_dir = lean_dir / ".lake/build"
    if not build_dir.is_dir():
        raise FileNotFoundError(f"Missing Lean build directory: {build_dir}")
    deps_hash, build_prefix = compute_hashes(lean_dir)
    external_roots = discover_external_roots(lean_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    grouped: dict[str, list[str]] = {s: [] for s in SUBSYSTEMS}
    for rel in _collect_relative_files(build_dir, exclude_top=("_ci_speeds",)):
        subsys = classify_build_path(rel, external_roots)
        if subsys is not None:
            grouped[subsys].append(rel)

    subsystems_meta: dict[str, dict] = {}
    for subsys in SUBSYSTEMS:
        files = grouped[subsys]
        if not files:
            continue
        parts, raw_bytes = _pack_paths_chunked(
            build_dir,
            files,
            out_dir,
            f"build-{subsys}.tar.xz",
            chunk_bytes=chunk_bytes,
            level=level,
        )
        subsystems_meta[subsys] = {
            "files": len(files),
            "uncompressed_bytes": raw_bytes,
            "compressed_bytes": sum(p["size"] for p in parts),
            "parts": parts,
        }

    manifest = {
        "schema": 1,
        "platform": "Linux-X64",
        "commit": commit,
        "created_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "cache_key": cache_key,
        "deps_tag": deps_tag,
        "deps_hash": deps_hash,
        "build_prefix": build_prefix,
        "external_roots": sorted(external_roots),
        "subsystems": subsystems_meta,
    }
    (out_dir / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    return manifest


def unpack_part_files(part_paths: Sequence[Path], dest_dir: Path) -> None:
    """Stream-decompress and verify `part_paths` (e.g. `.tar.xz*`, `.tar.zst*`, `.tar.gz*`) into `dest_dir`."""
    if not part_paths:
        return
    dest_dir.mkdir(parents=True, exist_ok=True)
    name = part_paths[0].name
    base_name = re.sub(r"\.part-\d+$", "", name)

    # A file, not a pipe: on a full disk tar prints a line per member, which would fill an unread pipe.
    tar_log = tempfile.TemporaryFile()
    tar_proc = subprocess.Popen(
        ["tar", "--no-same-owner", "-C", str(dest_dir), "-xf", "-"],
        stdin=subprocess.PIPE,
        stderr=tar_log,
    )
    tar_proc.log = tar_log  # type: ignore[attr-defined]

    if base_name.endswith(".tar.xz"):
        if shutil.which("xz"):
            # Try multi-threaded decompression when xz >= 5.4 supports `-T0` in decompression.
            decomp = subprocess.Popen(
                ["xz", "-T0", "-d", "-c"],
                stdin=subprocess.PIPE,
                stdout=tar_proc.stdin,
                stderr=subprocess.PIPE,
            )
            assert tar_proc.stdin is not None
            tar_proc.stdin.close()
            _stream_files_to_proc(part_paths, decomp, tar_proc)
            return
        _stream_python_lzma_to_tar(part_paths, tar_proc)
        return

    if base_name.endswith(".tar.zst"):
        if shutil.which("zstd"):
            decomp = subprocess.Popen(
                ["zstd", "-d", "-q", "-c"],
                stdin=subprocess.PIPE,
                stdout=tar_proc.stdin,
                stderr=subprocess.PIPE,
            )
            assert tar_proc.stdin is not None
            tar_proc.stdin.close()
            _stream_files_to_proc(part_paths, decomp, tar_proc)
            return
        if sys.version_info >= (3, 14):
            from compression import zstd as py_zstd  # type: ignore[import-not-found]

            decomp_obj = py_zstd.ZstdDecompressor()
            _stream_decompressor_to_tar(part_paths, decomp_obj, tar_proc)
            return
        raise RuntimeError("Decompressing .tar.zst requires `zstd` or Python 3.14")

    if base_name.endswith(".tar.gz") or base_name.endswith(".tgz"):
        if shutil.which("gzip"):
            decomp = subprocess.Popen(
                ["gzip", "-d", "-c"],
                stdin=subprocess.PIPE,
                stdout=tar_proc.stdin,
                stderr=subprocess.PIPE,
            )
            assert tar_proc.stdin is not None
            tar_proc.stdin.close()
            _stream_files_to_proc(part_paths, decomp, tar_proc)
            return
        import zlib

        _stream_decompressor_to_tar(part_paths, zlib.decompressobj(16 + zlib.MAX_WBITS), tar_proc)
        return

    raise ValueError(f"Unsupported archive format: {base_name}")


def _stream_files_to_proc(
    part_paths: Sequence[Path],
    decomp: subprocess.Popen[bytes],
    tar_proc: subprocess.Popen[bytes],
) -> None:
    assert decomp.stdin is not None
    broken_pipe = False
    try:
        for path in part_paths:
            with path.open("rb") as f:
                while True:
                    buf = f.read(1024 * 1024)
                    if not buf:
                        break
                    try:
                        decomp.stdin.write(buf)
                    except BrokenPipeError:
                        broken_pipe = True
                        break
            if broken_pipe:
                break
    finally:
        try:
            decomp.stdin.close()
        except BrokenPipeError:
            pass
    d_err = decomp.stderr.read() if decomp.stderr else b""
    d_rc = decomp.wait()
    t_rc = tar_proc.wait()
    tar_proc.log.seek(0)  # type: ignore[attr-defined]
    t_err = tar_proc.log.read(4000)  # type: ignore[attr-defined]
    if d_rc != 0 or t_rc != 0:
        raise RuntimeError(
            f"Unpack failed (decomp={d_rc}: {d_err.decode('utf-8', 'replace')}, "
            f"tar={t_rc}: {t_err.decode('utf-8', 'replace')})"
        )


def _stream_decompressor_to_tar(
    part_paths: Sequence[Path],
    decomp_obj,
    tar_proc: subprocess.Popen[bytes],
) -> None:
    assert tar_proc.stdin is not None
    try:
        for path in part_paths:
            with path.open("rb") as f:
                while True:
                    buf = f.read(1024 * 1024)
                    if not buf:
                        break
                    out = decomp_obj.decompress(buf)
                    if out:
                        tar_proc.stdin.write(out)
        tail = getattr(decomp_obj, "flush", lambda: b"")()
        if tail:
            tar_proc.stdin.write(tail)
    finally:
        try:
            tar_proc.stdin.close()
        except BrokenPipeError:
            pass
    t_rc = tar_proc.wait()
    tar_proc.log.seek(0)  # type: ignore[attr-defined]
    t_err = tar_proc.log.read(4000)  # type: ignore[attr-defined]
    if t_rc != 0:
        raise RuntimeError(f"tar extract failed ({t_rc}): {t_err.decode('utf-8', 'replace')}")


def _stream_python_lzma_to_tar(part_paths: Sequence[Path], tar_proc: subprocess.Popen[bytes]) -> None:
    _stream_decompressor_to_tar(part_paths, lzma.LZMADecompressor(), tar_proc)


# ---------------------------------------------------------------- GitHub Releases client


class _NoAuthCrossHostRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        new_req = super().redirect_request(req, fp, code, msg, headers, newurl)
        if new_req is None:
            return None
        if urllib.parse.urlparse(req.full_url).netloc != urllib.parse.urlparse(new_req.full_url).netloc:
            new_req.remove_header("Authorization")
        return new_req


_HTTP_OPENER = urllib.request.build_opener(_NoAuthCrossHostRedirect())


def _github_token() -> str:
    return os.environ.get("GH_TOKEN") or os.environ.get("GITHUB_TOKEN") or ""


def _gh_available() -> bool:
    return shutil.which("gh") is not None


def _api_get_json(repo: str, endpoint: str) -> object:
    path = f"repos/{repo}/{endpoint.lstrip('/')}"
    if _gh_available():
        proc = subprocess.run(
            ["gh", "api", path],
            capture_output=True,
            text=True,
        )
        if proc.returncode == 0:
            return json.loads(proc.stdout)
    url = f"https://api.github.com/{path}"
    headers = {
        "Accept": "application/vnd.github+json",
        "X-GitHub-Api-Version": "2022-11-28",
        "User-Agent": USER_AGENT,
    }
    if tok := _github_token():
        headers["Authorization"] = f"Bearer {tok}"
    req = urllib.request.Request(url, headers=headers)
    with _HTTP_OPENER.open(req, timeout=60) as resp:
        return json.loads(resp.read().decode("utf-8"))


def list_releases(repo: str, *, per_page: int = 50) -> list[dict]:
    data = _api_get_json(repo, f"releases?per_page={per_page}")
    assert isinstance(data, list)
    return [r for r in data if not r.get("draft", False)]


def _verify_file(path: Path, *, expected_size: int | None, expected_sha256: str | None) -> None:
    size = path.stat().st_size
    if expected_size is not None and size != expected_size:
        raise RuntimeError(f"Size mismatch for {path.name}: got {size}, expected {expected_size}")
    if expected_sha256 is not None:
        h = hashlib.sha256()
        with path.open("rb") as f:
            while True:
                chunk = f.read(1024 * 1024)
                if not chunk:
                    break
                h.update(chunk)
        got = h.hexdigest()
        if got != expected_sha256:
            raise RuntimeError(f"SHA-256 mismatch for {path.name}: got {got}, expected {expected_sha256}")


def download_asset(
    repo: str,
    tag: str,
    asset_name: str,
    dest_path: Path,
    *,
    expected_size: int | None = None,
    expected_sha256: str | None = None,
    retries: int = 3,
) -> Path:
    dest_path.parent.mkdir(parents=True, exist_ok=True)
    last_err: Exception | None = None
    for attempt in range(retries):
        try:
            dest_path.unlink(missing_ok=True)
            downloaded = False
            if _gh_available():
                proc = subprocess.run(
                    [
                        "gh",
                        "release",
                        "download",
                        tag,
                        "--repo",
                        repo,
                        "--pattern",
                        asset_name,
                        "--dir",
                        str(dest_path.parent),
                        "--clobber",
                    ],
                    capture_output=True,
                    text=True,
                )
                candidate = dest_path.parent / asset_name
                if proc.returncode == 0 and candidate.is_file():
                    if candidate != dest_path:
                        candidate.replace(dest_path)
                    downloaded = True
                elif proc.returncode != 0:
                    last_err = RuntimeError(proc.stderr.strip() or proc.stdout.strip())
            if not downloaded:
                url = f"https://github.com/{repo}/releases/download/{urllib.parse.quote(tag)}/{urllib.parse.quote(asset_name)}"
                headers = {"User-Agent": USER_AGENT}
                if tok := _github_token():
                    headers["Authorization"] = f"Bearer {tok}"
                req = urllib.request.Request(url, headers=headers)
                tmp = dest_path.with_suffix(dest_path.suffix + ".tmp")
                with _HTTP_OPENER.open(req, timeout=300) as resp, tmp.open("wb") as out:
                    shutil.copyfileobj(resp, out, length=1024 * 1024)
                tmp.replace(dest_path)
            _verify_file(dest_path, expected_size=expected_size, expected_sha256=expected_sha256)
            return dest_path
        except Exception as err:
            last_err = err
            dest_path.unlink(missing_ok=True)
            if attempt + 1 < retries:
                import time

                time.sleep(2 * (attempt + 1))
    raise RuntimeError(f"Failed downloading {asset_name} from release {tag}: {last_err}")


def fetch_manifest(repo: str, tag: str, name: str = "manifest.json") -> dict:
    with tempfile.TemporaryDirectory() as tmp:
        path = download_asset(repo, tag, name, Path(tmp) / name)
        return json.loads(path.read_text(encoding="utf-8"))


def _asset_names(release: dict) -> set[str]:
    return {str(a["name"]) for a in release.get("assets", [])}


def _sorted_build_releases(releases: list[dict]) -> list[dict]:
    items = [r for r in releases if str(r.get("tag_name", "")).startswith(BUILD_TAG_PREFIX)]
    return sorted(
        items,
        key=lambda r: (str(r.get("published_at") or r.get("created_at") or ""), str(r.get("tag_name", ""))),
        reverse=True,
    )


def resolve_build_release(
    repo: str,
    build_prefix: str,
    *,
    tag: str | None = None,
    allow_mismatch: bool = False,
) -> tuple[str, dict]:
    if tag is not None:
        manifest = fetch_manifest(repo, tag, "manifest.json")
        if not allow_mismatch and manifest.get("build_prefix") != build_prefix:
            raise RuntimeError(
                f"Release {tag} has build_prefix {manifest.get('build_prefix')[:12]}, "
                f"expected {build_prefix[:12]} for this checkout"
            )
        return tag, manifest

    releases = _sorted_build_releases(list_releases(repo))
    saw_prefixes: list[str] = []
    for rel in releases:
        rel_tag = str(rel["tag_name"])
        if "manifest.json" not in _asset_names(rel):
            continue
        manifest = fetch_manifest(repo, rel_tag, "manifest.json")
        cand_prefix = str(manifest.get("build_prefix", ""))
        if cand_prefix == build_prefix:
            return rel_tag, manifest
        saw_prefixes.append(f"{rel_tag} ({cand_prefix[:12]})")
    raise RuntimeError(
        f"No prebuilt release on {repo} matches build_prefix {build_prefix[:12]} "
        f"(checked: {', '.join(saw_prefixes[:5]) or 'none'})"
    )


def _format_mib(num_bytes: int) -> str:
    return f"{num_bytes / (1024 * 1024):.1f} MiB"


def _elan_home() -> Path:
    env = os.environ.get("ELAN_HOME")
    return Path(env).expanduser() if env else Path.home() / ".elan"


def _ensure_clean_elan_settings(elan_home: Path) -> None:
    settings = elan_home / "settings.toml"
    if settings.is_file():
        cleaned = sanitize_elan_settings(settings.read_text(encoding="utf-8", errors="replace"))
        settings.write_text(cleaned, encoding="utf-8")
    else:
        elan_home.mkdir(parents=True, exist_ok=True)
        settings.write_text('version = "12"\n', encoding="utf-8")


def _require_space(dest: Path, metas: Sequence[dict]) -> None:
    """Stop before downloading when the unpacked files and one archive at a time cannot fit."""
    if not metas:
        return
    need = sum(int(m["uncompressed_bytes"]) for m in metas) + max(int(m["compressed_bytes"]) for m in metas)
    free = shutil.disk_usage(dest).free
    if need > free:
        raise RuntimeError(f"not enough disk space at {dest}: need {_format_mib(need)}, free {_format_mib(free)}")


def _move_missing(source: Path, target: Path) -> None:
    """Rename each entry of `source` that `target` lacks into `target`, `build` last."""
    target.mkdir(parents=True, exist_ok=True)
    for entry in sorted(source.iterdir(), key=lambda p: (p.name == "build", p.name)):
        if not os.path.lexists(target / entry.name):
            entry.rename(target / entry.name)


def _install_deps_from_release(
    repo: str,
    deps_tag: str,
    deps_hash: str,
    lean_dir: Path,
    *,
    need_elan: bool,
    need_packages: bool,
    need_mathlib: bool,
    elan_home: Path,
) -> None:
    if not (need_elan or need_packages or need_mathlib):
        return
    manifest = fetch_manifest(repo, deps_tag, "deps-manifest.json")
    if manifest.get("deps_hash") != deps_hash:
        raise RuntimeError(
            f"Dependency release {deps_tag} hash mismatch: {manifest.get('deps_hash')} != {deps_hash}"
        )
    components = manifest.get("components", {})
    wanted = {"elan": need_elan, "packages": need_packages, "mathlib": need_mathlib}
    _require_space(lean_dir / ".lake", [components[c] for c, need in wanted.items() if need and c in components])

    def _fetch_and_extract(comp_name: str, dest: Path) -> None:
        comp = components.get(comp_name)
        if not comp:
            return
        with tempfile.TemporaryDirectory(prefix=f"tbe-{comp_name}-", dir=lean_dir / ".lake") as tmp:
            part_paths: list[Path] = []
            for pinfo in comp["parts"]:
                part_paths.append(
                    download_asset(
                        repo,
                        deps_tag,
                        pinfo["name"],
                        Path(tmp) / pinfo["name"],
                        expected_size=pinfo["size"],
                        expected_sha256=pinfo["sha256"],
                    )
                )
            unpack_part_files(part_paths, dest)

    def _stage_and_install(comp_name: str, rel: str) -> None:
        """A partial extraction must never look like complete packages or a complete Mathlib."""
        with tempfile.TemporaryDirectory(prefix="deps.seed-", dir=lean_dir / ".lake") as stage:
            _fetch_and_extract(comp_name, Path(stage))
            _move_missing(Path(stage) / rel, lean_dir / rel)

    if need_elan and "elan" in components:
        warn(f"installing toolchain into {elan_home} from {deps_tag}")
        tmp_elan = elan_home.with_name(f"{elan_home.name}.seed-{os.getpid()}")
        try:
            _fetch_and_extract("elan", tmp_elan)
            _ensure_clean_elan_settings(tmp_elan)
            if not elan_home.exists():
                tmp_elan.rename(elan_home)
            else:
                # Keep the user's settings, overrides, other toolchains and running binaries.
                _move_missing(tmp_elan / "bin", elan_home / "bin")
                _move_missing(tmp_elan / "toolchains", elan_home / "toolchains")
                shutil.rmtree(tmp_elan, ignore_errors=True)
        except BaseException:
            shutil.rmtree(tmp_elan, ignore_errors=True)
            raise

    if need_packages and "packages" in components:
        warn(f"restoring Lake packages into {lean_dir / '.lake/packages'} from {deps_tag}")
        _stage_and_install("packages", ".lake")

    if need_mathlib and "mathlib" in components and (lean_dir / "vendor/mathlib").is_dir():
        warn(f"restoring vendored Mathlib artifacts from {deps_tag}")
        _stage_and_install("mathlib", "vendor/mathlib/.lake")


def _prune_deleted_modules(lean_dir: Path) -> None:
    tools_dir = Path(__file__).resolve().parent
    if str(tools_dir) not in sys.path:
        sys.path.insert(0, str(tools_dir))
    import prune_lean_cache

    if (lean_dir / ".lake/build/lib/lean").is_dir():
        prune_lean_cache.prune(lean_dir)


def seed_from_release(
    lean_dir: Path,
    *,
    repo: str | None = None,
    release_tag: str | None = None,
    subsystems: Sequence[str] | None = None,
    for_targets: Sequence[str] | None = None,
    dry_run: bool = False,
    force: bool = False,
) -> int:
    """Populate `lean/.lake` (and missing deps/toolchain) from a GitHub Release."""
    system = platform.system()
    machine = platform.machine().lower()
    if not dry_run and (system != "Linux" or machine not in ("x86_64", "amd64")):
        warn(
            f"prebuilt releases only target Linux x86_64 (this host is {system} {machine}); "
            "seed from a local checkout or run `lake exe cache get && lake build --wfail` instead"
        )
        return 1

    resolved_repo = repo or DEFAULT_REPO
    deps_hash, build_prefix = compute_hashes(lean_dir)
    toolchain_text = (lean_dir / "lean-toolchain").read_text(encoding="utf-8").strip()
    tc_dir = toolchain_dir_name(toolchain_text)

    if for_targets:
        selected, counts = select_subsystems_for_targets(lean_dir, for_targets)
        print(
            "selected subsystems from --for: "
            + ", ".join(f"{name} ({counts.get(name, 0)} modules)" for name in selected)
        )
    else:
        selected = parse_subsystems_arg(subsystems)

    tag, manifest = resolve_build_release(
        resolved_repo, build_prefix, tag=release_tag, allow_mismatch=force
    )
    available = manifest.get("subsystems", {})
    to_fetch = [s for s in selected if s in available]

    lake_dir = lean_dir / ".lake"
    build_dir = lake_dir / "build"
    receipt_path = lake_dir / SEED_RECEIPT_NAME
    existing_lake = lake_dir.exists() or lake_dir.is_symlink()

    already_seeded: set[str] = set()
    if build_dir.is_dir() and receipt_path.is_file() and not force:
        try:
            prev = json.loads(receipt_path.read_text(encoding="utf-8"))
            already_seeded = set(prev.get("subsystems", []))
            if prev.get("tag") and prev.get("tag") != tag:
                warn(
                    f"existing .lake was seeded from {prev['tag']}, adding from {tag} "
                    "(pass --force to re-extract already-seeded subsystems)"
                )
        except (OSError, ValueError):
            pass

    if existing_lake and not force:
        to_fetch = [s for s in to_fetch if s not in already_seeded]

    if to_fetch and build_dir.is_dir() and not receipt_path.is_file() and not force:
        raise RuntimeError(
            f"{build_dir} was not seeded from a release; unpacking over it would replace your own "
            "build products (pass --force to do that)"
        )

    elan_home = _elan_home()
    need_elan = not (elan_home / "toolchains" / tc_dir).is_dir()
    need_packages = not (lean_dir / ".lake/packages").is_dir()
    need_mathlib = (lean_dir / "vendor/mathlib").is_dir() and not (
        lean_dir / "vendor/mathlib/.lake/build"
    ).is_dir()

    dl_bytes = sum(available[s]["compressed_bytes"] for s in to_fetch)
    print(f"release: {tag} (commit {manifest['commit'][:12]} on {resolved_repo})")
    print(
        "subsystems: "
        + (", ".join(f"{s} ({_format_mib(available[s]['compressed_bytes'])})" for s in to_fetch) or "all requested already present")
    )
    print(f"download size (build): {_format_mib(dl_bytes)}")
    if need_elan or need_packages or need_mathlib:
        missing_deps = [
            name
            for name, flag in (("elan", need_elan), ("packages", need_packages), ("mathlib", need_mathlib))
            if flag
        ]
        print(f"missing deps from {manifest['deps_tag']}: {', '.join(missing_deps)}")

    if dry_run:
        return 0

    if not existing_lake:
        lake_dir.mkdir(parents=True, exist_ok=True)
    _install_deps_from_release(
        resolved_repo,
        manifest["deps_tag"],
        deps_hash,
        lean_dir,
        need_elan=need_elan,
        need_packages=need_packages,
        need_mathlib=need_mathlib,
        elan_home=elan_home,
    )

    if to_fetch:
        _require_space(lake_dir, [available[s] for s in to_fetch])
        target_build = build_dir
        staged_build: Path | None = None
        if not build_dir.exists():
            staged_build = lake_dir / f"build.seed-{os.getpid()}"
            target_build = staged_build
        try:
            for subsys in to_fetch:
                smeta = available[subsys]
                print(
                    f"downloading & unpacking {subsys} ({smeta['files']} files, "
                    f"{_format_mib(smeta['compressed_bytes'])})...",
                    flush=True,
                )
                with tempfile.TemporaryDirectory(prefix=f"tbe-{subsys}-", dir=lake_dir) as tmp:
                    part_paths: list[Path] = []
                    for pinfo in smeta["parts"]:
                        part_paths.append(
                            download_asset(
                                resolved_repo,
                                tag,
                                pinfo["name"],
                                Path(tmp) / pinfo["name"],
                                expected_size=pinfo["size"],
                                expected_sha256=pinfo["sha256"],
                            )
                        )
                    unpack_part_files(part_paths, target_build)
            if staged_build is not None:
                staged_build.rename(build_dir)
        except BaseException:
            if staged_build is not None:
                shutil.rmtree(staged_build, ignore_errors=True)
            raise

    _prune_deleted_modules(lean_dir)
    final_subs = [s for s in SUBSYSTEMS if s in (already_seeded | set(to_fetch))]
    receipt = {
        "schema": 1,
        "tag": tag,
        "commit": manifest["commit"],
        "deps_tag": manifest["deps_tag"],
        "build_prefix": manifest["build_prefix"],
        "subsystems": final_subs,
    }
    receipt_path.write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8")

    if shutil.which("lake") is None:
        print(f'note: add `export PATH="{elan_home / "bin"}:$PATH"` to invoke `lake` directly')
    print("seeded lean/.lake from release; next: uv run tools/lean_cache.py build")
    return 0


# ------------------------------------------------------------ CI workflow actions


def _parse_iso_ts(value: str) -> datetime:
    return datetime.fromisoformat(value.replace("Z", "+00:00"))


def check_run_lean_job_green(repo: str, run_id: int) -> tuple[bool, str]:
    page = 1
    while True:
        data = _api_get_json(repo, f"actions/runs/{run_id}/jobs?per_page=100&page={page}")
        assert isinstance(data, dict)
        jobs = data.get("jobs", [])
        for job in jobs:
            if job.get("name") == BUILD_JOB_NAME:
                concl = str(job.get("conclusion") or "")
                status = str(job.get("status") or "")
                return (status == "completed" and concl == "success"), f"{status}:{concl}"
        if len(jobs) < 100:
            break
        page += 1
    return False, "missing"


def verify_sha_green(repo: str, sha: str, *, workflow_name: str = "Checks") -> tuple[bool, int | None, str]:
    data = _api_get_json(repo, f"actions/runs?head_sha={sha}&branch=main&status=completed&per_page=20")
    assert isinstance(data, dict)
    for run in data.get("workflow_runs", []):
        if run.get("name") != workflow_name:
            continue
        if run.get("conclusion") != "success":
            continue
        run_id = int(run["id"])
        ok, detail = check_run_lean_job_green(repo, run_id)
        if ok:
            return True, run_id, detail
    return False, None, "no completed green Lean job for commit on main"


def latest_green_checks_sha(repo: str, *, workflow_name: str = "Checks") -> tuple[str | None, int | None]:
    """Return `(head_sha, run_id)` for the newest completed green `Checks` run on `main`."""
    data = _api_get_json(repo, "actions/workflows/checks.yml/runs?branch=main&status=completed&per_page=30")
    assert isinstance(data, dict)
    for run in data.get("workflow_runs", []):
        if run.get("name") != workflow_name:
            continue
        if run.get("conclusion") != "success":
            continue
        if run.get("event") == "pull_request":
            continue
        if run.get("head_branch") != "main":
            continue
        head_repo = run.get("head_repository")
        if isinstance(head_repo, dict) and head_repo.get("full_name") not in (None, repo):
            continue
        run_id = int(run["id"])
        ok, _ = check_run_lean_job_green(repo, run_id)
        if ok:
            return str(run["head_sha"]), run_id
    return None, None


def _list_all_releases(repo: str, *, per_page: int = 30) -> list[dict]:
    data = _api_get_json(repo, f"releases?per_page={per_page}")
    assert isinstance(data, list)
    return list(data)


def _cleanup_failed_release(repo: str, tag: str) -> bool:
    """Return True if `tag` is already published; otherwise clean up any leftover draft/tag."""
    try:
        releases = _list_all_releases(repo)
    except Exception as err:
        # The tag may belong to a release that was in fact published: delete nothing.
        warn(f"could not list releases ({err}); leaving {tag} alone")
        return False
    for rel in releases:
        if str(rel.get("tag_name", "")) != tag:
            continue
        if not rel.get("draft", False):
            return True
        rel_id = rel.get("id")
        if rel_id is not None:
            subprocess.run(
                ["gh", "api", "-X", "DELETE", f"repos/{repo}/releases/{rel_id}"],
                capture_output=True,
                check=False,
            )
    subprocess.run(
        ["gh", "api", "-X", "DELETE", f"repos/{repo}/git/refs/tags/{urllib.parse.quote(tag, safe='')}"],
        capture_output=True,
        check=False,
    )
    return False


def create_release_with_retry(
    repo: str,
    tag: str,
    asset_paths: Sequence[Path],
    *,
    target: str,
    title: str,
    notes: str,
    attempts: int = 3,
    retry_delay_s: float = 10.0,
) -> None:
    """Create a GitHub Release with `--latest=false`, cleaning partial drafts across retries."""
    if not asset_paths:
        raise ValueError("create_release_with_retry requires at least one asset")
    last_err: Exception | None = None
    for attempt in range(attempts):
        cmd = [
            "gh",
            "release",
            "create",
            tag,
            *[str(p) for p in asset_paths],
            "--repo",
            repo,
            "--target",
            target,
            "--title",
            title,
            "--notes",
            notes,
            "--latest=false",
        ]
        proc = subprocess.run(cmd, capture_output=True, text=True)
        if proc.returncode == 0:
            return
        last_err = RuntimeError(proc.stderr.strip() or proc.stdout.strip() or f"gh exited {proc.returncode}")
        if _cleanup_failed_release(repo, tag):
            return
        if attempt + 1 < attempts:
            warn(f"release {tag} upload failed (attempt {attempt + 1}/{attempts}): {last_err}; retrying")
            time.sleep(retry_delay_s * (attempt + 1))
    raise RuntimeError(f"Failed creating release {tag} after {attempts} attempt(s): {last_err}")


def decide_publish(
    lean_dir: Path,
    *,
    repo: str,
    target_sha: str,
    run_id: int | None = None,
    force: bool = False,
    min_interval_hours: float = 23.0,
) -> dict:
    if run_id is not None:
        ok, detail = check_run_lean_job_green(repo, run_id)
        if not ok:
            return {
                "publish_deps": False,
                "publish_build": False,
                "reason": f"triggering Checks run {run_id} Lean job is not success ({detail})",
            }

    deps_hash, build_prefix = compute_hashes(lean_dir, git_rev=target_sha)
    deps_tag = f"{DEPS_TAG_PREFIX}{deps_hash[:16]}"
    releases = list_releases(repo)
    existing_tags = {str(r.get("tag_name", "")) for r in releases}
    publish_deps = deps_tag not in existing_tags

    build_releases = _sorted_build_releases(releases)
    publish_build = True
    reason = "no prior build release"

    if build_releases and not force:
        latest_rel = build_releases[0]
        latest_tag = str(latest_rel["tag_name"])
        latest_ts_str = str(latest_rel.get("published_at") or latest_rel.get("created_at") or "")
        latest_manifest: dict | None = None
        if "manifest.json" in _asset_names(latest_rel):
            latest_manifest = fetch_manifest(repo, latest_tag, "manifest.json")

        for rel in build_releases[:5]:
            if "manifest.json" not in _asset_names(rel):
                continue
            m = latest_manifest if rel is latest_rel and latest_manifest is not None else fetch_manifest(
                repo, str(rel["tag_name"]), "manifest.json"
            )
            if m.get("commit") == target_sha:
                publish_build = False
                reason = f"commit {target_sha[:12]} already published in {rel['tag_name']}"
                break

        if publish_build and latest_manifest is not None and latest_ts_str:
            age_hours = (datetime.now(timezone.utc) - _parse_iso_ts(latest_ts_str)).total_seconds() / 3600.0
            same_prefix = latest_manifest.get("build_prefix") == build_prefix
            if same_prefix and age_hours < min_interval_hours:
                publish_build = False
                reason = (
                    f"latest release {latest_tag} is {age_hours:.1f}h old (< {min_interval_hours:.1f}h) "
                    "with identical build_prefix"
                )
            elif not same_prefix:
                reason = f"build_prefix changed vs {latest_tag}"
            else:
                reason = f"latest release {latest_tag} is {age_hours:.1f}h old (>= {min_interval_hours:.1f}h)"
    elif force:
        reason = "forced by workflow_dispatch"

    return {
        "publish_deps": publish_deps,
        "publish_build": publish_build,
        "deps_tag": deps_tag,
        "deps_hash": deps_hash,
        "build_prefix": build_prefix,
        "target_sha": target_sha,
        "reason": reason,
    }


def extract_sha_from_cache_key(cache_key: str) -> str | None:
    m = SHA_FROM_CACHE_KEY_RE.search(cache_key.strip())
    return m.group(1) if m else None


def prune_old_releases(
    repo: str,
    *,
    keep_builds: int = 3,
    keep_deps: int = 2,
    dry_run: bool = False,
) -> list[str]:
    releases = list_releases(repo)
    deleted: list[str] = []

    builds = _sorted_build_releases(releases)
    deps = sorted(
        [r for r in releases if str(r.get("tag_name", "")).startswith(DEPS_TAG_PREFIX)],
        key=lambda r: (str(r.get("published_at") or r.get("created_at") or ""), str(r.get("tag_name", ""))),
        reverse=True,
    )

    # A kept build is useless without its dependencies, however old their release is. An unreadable
    # manifest stops the pruning here, before anything is deleted.
    needed = {
        str(fetch_manifest(repo, str(rel["tag_name"]), "manifest.json")["deps_tag"])
        for rel in builds[:keep_builds]
    }

    for group, keep in ((builds, keep_builds), (deps, keep_deps)):
        for rel in group[keep:]:
            tag = str(rel["tag_name"])
            if tag in needed:
                continue
            if not dry_run:
                subprocess.run(
                    ["gh", "release", "delete", tag, "--repo", repo, "--yes", "--cleanup-tag"],
                    check=True,
                )
            deleted.append(tag)
    return deleted


def _write_github_output(path: Path | None, values: dict[str, object]) -> None:
    if path is None:
        return
    with path.open("a", encoding="utf-8") as f:
        for k, v in values.items():
            val = "true" if v is True else "false" if v is False else str(v)
            f.write(f"{k}={val}\n")


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_hashes = sub.add_parser("hashes", help="print deps_hash and build_prefix for lean/")
    p_hashes.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_hashes.add_argument("--git-rev", default=None)

    p_sel = sub.add_parser("select-subsystems", help="resolve minimal subsystems for target(s)")
    p_sel.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_sel.add_argument("targets", nargs="+")

    p_pack_deps = sub.add_parser("pack-deps", help="pack toolchain, packages, and vendored mathlib")
    p_pack_deps.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_pack_deps.add_argument("--elan-home", type=Path, default=_elan_home())
    p_pack_deps.add_argument("--out-dir", type=Path, required=True)
    p_pack_deps.add_argument("--chunk-mib", type=int, default=1500)
    p_pack_deps.add_argument("--level", type=int, default=2)

    p_pack_build = sub.add_parser("pack-build", help="pack subsystem-split lean/.lake/build archives")
    p_pack_build.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_pack_build.add_argument("--out-dir", type=Path, required=True)
    p_pack_build.add_argument("--commit", required=True)
    p_pack_build.add_argument("--deps-tag", required=True)
    p_pack_build.add_argument("--cache-key", default="")
    p_pack_build.add_argument("--chunk-mib", type=int, default=1500)
    p_pack_build.add_argument("--level", type=int, default=2)

    p_latest = sub.add_parser("latest-green-sha", help="find newest green Checks SHA on main")
    p_latest.add_argument("--repo", default=None)
    p_latest.add_argument("--github-output", type=Path, default=None)

    p_decide = sub.add_parser("decide-publish", help="decide whether CI should publish deps/build releases")
    p_decide.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_decide.add_argument("--repo", default=None)
    p_decide.add_argument("--target-sha", required=True)
    p_decide.add_argument("--run-id", type=int, default=None)
    p_decide.add_argument("--force", action="store_true")
    p_decide.add_argument("--min-interval-hours", type=float, default=23.0)
    p_decide.add_argument("--github-output", type=Path, default=None)

    p_verify = sub.add_parser("verify-sha-green", help="verify matched cache SHA passed Lean CI on main")
    p_verify.add_argument("--repo", default=None)
    p_verify.add_argument("--cache-key", default="")
    p_verify.add_argument("--sha", default=None)
    p_verify.add_argument("--github-output", type=Path, default=None)

    p_pub = sub.add_parser("publish-release", help="create a release atomically with draft cleanup and retries")
    p_pub.add_argument("--repo", default=None)
    p_pub.add_argument("--tag", required=True)
    p_pub.add_argument("--target", required=True)
    p_pub.add_argument("--title", required=True)
    p_pub.add_argument("--notes", required=True)
    p_pub.add_argument("--attempts", type=int, default=3)
    p_pub.add_argument("assets", nargs="+", type=Path)

    p_prune = sub.add_parser("prune-releases", help="delete old prebuilt Lean releases and tags")
    p_prune.add_argument("--repo", default=None)
    p_prune.add_argument("--keep-builds", type=int, default=3)
    p_prune.add_argument("--keep-deps", type=int, default=2)
    p_prune.add_argument("--dry-run", action="store_true")

    args = parser.parse_args(argv)

    if args.cmd == "hashes":
        dh, bp = compute_hashes(args.lean_dir, git_rev=args.git_rev)
        print(json.dumps({"deps_hash": dh, "build_prefix": bp}))
        return 0

    if args.cmd == "select-subsystems":
        selected, counts = select_subsystems_for_targets(args.lean_dir, args.targets)
        print(json.dumps({"subsystems": selected, "counts": counts}))
        return 0

    if args.cmd == "pack-deps":
        manifest = pack_deps(
            args.lean_dir,
            args.elan_home,
            args.out_dir,
            chunk_bytes=args.chunk_mib * 1024 * 1024,
            level=args.level,
        )
        print(json.dumps(manifest, indent=2))
        return 0

    if args.cmd == "pack-build":
        manifest = pack_build(
            args.lean_dir,
            args.out_dir,
            commit=args.commit,
            deps_tag=args.deps_tag,
            cache_key=args.cache_key,
            chunk_bytes=args.chunk_mib * 1024 * 1024,
            level=args.level,
        )
        print(json.dumps(manifest, indent=2))
        return 0

    if args.cmd == "latest-green-sha":
        repo = args.repo or infer_repo(Path.cwd())
        sha, run_id = latest_green_checks_sha(repo)
        found = sha is not None
        _write_github_output(
            args.github_output,
            {"found": found, "sha": sha or "", "run_id": run_id or ""},
        )
        print(json.dumps({"found": found, "sha": sha, "run_id": run_id}))
        return 0

    if args.cmd == "decide-publish":
        repo = args.repo or infer_repo(args.lean_dir.parent)
        decision = decide_publish(
            args.lean_dir,
            repo=repo,
            target_sha=args.target_sha,
            run_id=args.run_id,
            force=args.force,
            min_interval_hours=args.min_interval_hours,
        )
        _write_github_output(args.github_output, decision)
        print(json.dumps(decision, indent=2))
        return 0

    if args.cmd == "verify-sha-green":
        repo = args.repo or infer_repo(Path.cwd())
        sha = args.sha or extract_sha_from_cache_key(args.cache_key)
        if not sha:
            _write_github_output(args.github_output, {"green": False, "sha": "", "reason": "no SHA in cache key"})
            return 1
        ok, run_id, detail = verify_sha_green(repo, sha)
        _write_github_output(
            args.github_output,
            {"green": ok, "sha": sha, "run_id": run_id or "", "reason": detail},
        )
        print(json.dumps({"green": ok, "sha": sha, "run_id": run_id, "reason": detail}))
        return 0 if ok else 1

    if args.cmd == "publish-release":
        repo = args.repo or infer_repo(Path.cwd())
        create_release_with_retry(
            repo,
            args.tag,
            args.assets,
            target=args.target,
            title=args.title,
            notes=args.notes,
            attempts=args.attempts,
        )
        return 0

    if args.cmd == "prune-releases":
        repo = args.repo or infer_repo(Path.cwd())
        deleted = prune_old_releases(
            repo,
            keep_builds=args.keep_builds,
            keep_deps=args.keep_deps,
            dry_run=args.dry_run,
        )
        print(json.dumps({"deleted": deleted}))
        return 0

    return 2


if __name__ == "__main__":
    sys.exit(main())
