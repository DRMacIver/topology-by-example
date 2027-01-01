"""Dynamic persistent multi-wave DAG sharder and artifact sync for cold Lean CI.

Reads ``lean/lakefile.toml``, the live ``lean/`` import graph, and optional measured
per-module timings (``tools/lean_ci_timings.json``) to partition the default Lean
build into ``W`` sequential waves (up to ``max_waves``, default 9) executed by ``N``
persistent worker runners (17..19 depending on concurrent jobs) alongside 1 pipelined
Merge+Lint runner (<= 20 concurrent jobs total, matching GitHub Actions' public-repo
runner limit):

- **Wave 0 (short, zero-duplication speed probe)**: builds ~140-160 leaf/near-leaf
  modules with ``dup = 1.00x`` (~14-22s even on slow VMs). Each worker records a
  Bayesian-shrunk speed ratio into ``_ci_speeds/w0-{W}.json`` inside its Wave 0 archive.
- **Continuous adaptive rebalancing (after Wave 0, Wave 1, and Wave 2)**:
  right after ``sync-wave 0``, ``sync-wave 1``, and ``sync-wave 2``, every worker and
  Merge deterministically run ``rebalance --after-wave k`` (~1.5s). Waves 1 and 2
  record full 4-core-saturated module timings (20..120 samples per VM) into unique
  wave-numbered speed files ``_ci_speeds/w{k}-{W}.json``, eliminating both 2x VM speed
  variance and Wave 0 low-concurrency turbo-boost bias.
- **Pipelined Merge+Lint**: Merge streams waves ``0 .. W-2`` and lints each completed
  intermediate wave while workers build the next wave. Workers do zero linting on the
  final wave ``W-1``; Merge lints Wave ``W-1`` together with the minimal merge root
  in parallel with post-build verification checks.

Every buildable module has exactly one canonical upload owner, and every
``TopologyByExample.*`` module has exactly one canonical lint owner.

Stdlib-only (Python 3.11+) so CI planning and artifact sync need no virtual env.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
from collections.abc import Callable, Collection
from concurrent.futures import ThreadPoolExecutor, as_completed
import hashlib
import heapq
import io
import json
import marshal
import math
import os
from pathlib import Path
import random
import re
import shutil
import statistics
import subprocess
import sys
import tempfile
import time
import tomllib
import urllib.error
import urllib.parse
import urllib.request
import zipfile

try:
    from topology_by_example import _query as _NATIVE_QUERY
except Exception:
    _NATIVE_QUERY = None

_NATIVE_SCAN_HEADERS = getattr(_NATIVE_QUERY, "scan_lean_headers", None)
_NATIVE_PLAN_WAVES = getattr(_NATIVE_QUERY, "plan_ci_waves", None)
_NATIVE_PACK_WAVE = getattr(_NATIVE_QUERY, "pack_ci_wave", None)
_NATIVE_TOPO_ORDER = getattr(_NATIVE_QUERY, "topo_order_ci", None)
_NATIVE_WAVE_RECORDS = getattr(_NATIVE_QUERY, "wave_records_ci", None)
_NATIVE_STAT_FP = getattr(_NATIVE_QUERY, "stat_fingerprint", None)
_SHARED_STATE = sys.modules.get("_tbx_lean_ci_shards_state")
if _SHARED_STATE is None:
    import types as _types

    _SHARED_STATE = _types.ModuleType("_tbx_lean_ci_shards_state")
    _SHARED_STATE.graph_cache = {}
    _SHARED_STATE.graph_index_cache = {}
    _SHARED_STATE.topo_cache = {}
    _SHARED_STATE.file_scans = {}
    sys.modules["_tbx_lean_ci_shards_state"] = _SHARED_STATE

_GRAPH_CACHE: dict[str, tuple[str, dict[str, Path], set[str], set[str], dict[str, set[str]], dict[str, set[str]], dict[str, int]]] = _SHARED_STATE.graph_cache
_GRAPH_INDEX_CACHE: dict[int, tuple[list[str], dict[str, int], list[list[int]], list[list[int]] | None]] = _SHARED_STATE.graph_index_cache
_CPU_INDEX_CACHE: dict[tuple[int, int, int], list[float]] = getattr(_SHARED_STATE, "cpu_index_cache", {})
_SHARED_STATE.cpu_index_cache = _CPU_INDEX_CACHE
_TOPO_CACHE: dict[tuple[int, int], list[str]] = _SHARED_STATE.topo_cache

IMPORT_LINE_RE = re.compile(
    rb"^\s*(?:public\s+|meta\s+)*import\s+(?:all\s+)?([A-Za-z0-9_.]+)"
)

BUILT_TIME_RE = re.compile(
    r"Built\s+([A-Za-z0-9_.]+)\s+\(([0-9]+(?:\.[0-9]+)?)(ms|s)\)"
)

# Minimal tiny root aggregator left for Merge so Merge `lake build --wfail` compiles
# virtually nothing (~10s up-to-date check instead of rebuilding TopologyByExample.lean).
MERGE_SEED_EXACT = frozenset({
    "TopologyByExample.OpenProblems.Solutions",
})

DEFAULT_TIMINGS_PATH = Path(__file__).resolve().with_name("lean_ci_timings.json")
EFF_CORES_PER_RUNNER = 2.95
WAVE0_BUDGET_S = 20.0
WAVE0_MAX_DUP_S = 0.0
SYNC_OVERHEAD_S = 22.0
# Baseline wave budgets. `_wave_budgets` scales the whole grid as the library grows.
TUNE_BUDGETS_S = (58.0, 62.0, 65.0, 68.0, 71.0, 74.0, 79.0, 84.0, 88.0, 94.0, 102.0, 110.0)
MIN_SPEED_RATIO = 0.55
MAX_SPEED_RATIO = 2.00
COLD_MAX_DIRECT_FILES = 80
COLD_MAX_IMPACTED_MODULES = 250
COLD_MAX_WALL_S = 420.0
SILO_PREFIXES = ("HilbertSmith.", "HSFormal.", "TauCeti.", "OAI.")
SILO_EXTRA_PREFIXES = ("VaughtConjecture.", "InfinitaryLogic.", "PalomarProof.", "Palomar.")

IMPORT_ALL_LINE_RE = re.compile(
    rb"^\s*(?:public\s+|meta\s+)*import\s+all\s+([A-Za-z0-9_.]+)"
)
HUNK_HEADER_RE = re.compile(r"^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@")
THEOREM_HEADER_RE = re.compile(
    r"^(?:(?:private|protected|public|noncomputable|unsafe|partial)\s+)*(?:theorem|lemma)\b"
)
PROOF_BY_RE = re.compile(r":=\s*by\b")
INTERFACE_LINE_PREFIXES = (
    "public ",
    "private ",
    "protected ",
    "import ",
    "attribute",
    "@[",
    "set_option ",
    "export ",
    "open ",
    "variable ",
    "universe ",
    "notation",
    "macro",
    "syntax",
    "elab",
    "section",
    "namespace",
    "end ",
    "theorem ",
    "lemma ",
    "def ",
    "abbrev ",
    "structure ",
    "class ",
    "inductive ",
    "instance ",
    "opaque ",
    "axiom ",
    "noncomputable ",
)


def _load_lake_libs(lean_dir: Path) -> tuple[list[dict], list[str]]:
    with (lean_dir / "lakefile.toml").open("rb") as f:
        cfg = tomllib.load(f)
    libs = cfg.get("lean_lib", [])
    default_targets = cfg.get("defaultTargets", ["TopologyByExample"])
    return libs, default_targets


def _discover_modules(lean_dir: Path) -> tuple[dict[str, Path], set[str]]:
    """Return ``(mod_to_path, root_glob_modules)`` for all non-Wip modules."""
    libs, default_targets = _load_lake_libs(lean_dir)
    src_dirs: list[Path] = []
    seen_dirs: set[Path] = set()
    for lib in libs:
        sd = (lean_dir / lib.get("srcDir", ".")).resolve()
        if sd not in seen_dirs:
            seen_dirs.add(sd)
            src_dirs.append(sd)

    mod_to_path: dict[str, Path] = {}
    for sd in src_dirs:
        if not sd.is_dir():
            continue
        # Walk with os.scandir in sorted name order without entering hidden top-level
        # directories, separate Lake packages, or ``Wip``.
        top = os.fspath(sd)

        def _walk_lean(dirpath: str, parts: tuple[str, ...]) -> None:
            with os.scandir(dirpath) as it:
                entries = sorted(it, key=lambda e: e.name)
            subdirs: list[tuple[str, tuple[str, ...]]] = []
            for entry in entries:
                ename = entry.name
                if entry.is_dir(follow_symlinks=False):
                    if ename == "Wip" or ename.startswith("."):
                        continue
                    if not parts and sd == lean_dir.resolve() and ename in {"vendor", "Textbooks"}:
                        continue
                    subdirs.append((entry.path, (*parts, ename)))
                elif ename.endswith(".lean"):
                    stem = ename if ename == ".lean" else ename[:-5]
                    if (not parts and stem.startswith(".")) or stem == "Wip":
                        continue
                    mod = ".".join((*parts, stem)) if parts else stem
                    mod_to_path.setdefault(mod, Path(entry.path))
            for sp, sparts in subdirs:
                _walk_lean(sp, sparts)

        _walk_lean(top, ())

    default_set = set(default_targets)
    root_globs: set[str] = set()
    for lib in libs:
        if lib.get("name") not in default_set:
            continue
        globs = lib.get("globs")
        if not globs:
            globs = [lib["name"]]
        for g in globs:
            if g.endswith(".+"):
                prefix = g[:-2]
                prefix_dot = prefix + "."
                for m in mod_to_path:
                    if m == prefix or m.startswith(prefix_dot):
                        root_globs.add(m)
            elif g.endswith(".*"):
                prefix = g[:-2]
                prefix_dot = prefix + "."
                for m in mod_to_path:
                    if m.startswith(prefix_dot) and "." not in m[len(prefix_dot):]:
                        root_globs.add(m)
            else:
                if g in mod_to_path:
                    root_globs.add(g)

    return mod_to_path, root_globs


def _header_keyword(st: bytes) -> bytes:
    """Return a stripped header line without a trailing ``--`` comment."""
    return st.split(b"--", 1)[0].rstrip()


def _scan_header_imports(raw: bytes) -> tuple[set[str], bool]:
    """Extract top-of-file imports from raw Lean bytes; return ``(imports, finished_header)``."""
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
        if _header_keyword(st) in (b"module", b"prelude"):
            continue
        m = IMPORT_LINE_RE.match(line)
        if m:
            ds.add(m.group(1).decode("ascii"))
            continue
        return ds, True
    return ds, False


#: path -> (its modification time and size, its imports, its line count): a file read once is
#: not read again by a later plan of the same process while it is unchanged
_FILE_SCANS: dict[str, tuple[tuple[int, int], frozenset[str], int]] = _SHARED_STATE.file_scans


def _file_imports_and_lines(p: Path) -> tuple[frozenset[str], int]:
    key = os.fspath(p)
    st = os.stat(key)
    stamp = (st.st_mtime_ns, st.st_size)
    hit = _FILE_SCANS.get(key)
    if hit is None or hit[0] != stamp:
        raw = p.read_bytes()
        hit = _FILE_SCANS[key] = (stamp, frozenset(_scan_header_imports(raw)[0]), raw.count(b"\n") + 1)
    return hit[1], hit[2]


def _build_graph(
    mod_to_path: dict[str, Path],
    root_globs: set[str],
    known_timings: dict[str, float] | None = None,
) -> tuple[set[str], dict[str, set[str]], dict[str, set[str]], dict[str, int]]:
    """Return reachable modules, forward deps, reverse deps, and line counts."""
    raw_deps: dict[str, set[str]] = {}
    lines_map: dict[str, int] = {}
    timings = known_timings or {}

    if _NATIVE_SCAN_HEADERS is not None and len(mod_to_path) >= 32:
        uncached: list[tuple[str, str, tuple[int, int], bool]] = []
        for m, p in mod_to_path.items():
            key = os.fspath(p)
            st = os.stat(key)
            stamp = (st.st_mtime_ns, st.st_size)
            need_lines = m not in timings
            hit = _FILE_SCANS.get(key)
            if hit is not None and hit[0] == stamp and (not need_lines or hit[2] > 0):
                imps, lines_map[m] = hit[1], hit[2]
                raw_deps[m] = {imp for imp in imps if imp in mod_to_path and imp != m}
            else:
                uncached.append((m, key, stamp, need_lines))
        if uncached:
            scanned = _NATIVE_SCAN_HEADERS(
                [key for _, key, _, _ in uncached],
                [nl for _, _, _, nl in uncached],
            )
            for (m, key, stamp, _), (imps_list, nlines) in zip(uncached, scanned):
                imps_f = frozenset(imps_list)
                _FILE_SCANS[key] = (stamp, imps_f, nlines)
                lines_map[m] = nlines
                raw_deps[m] = {imp for imp in imps_f if imp in mod_to_path and imp != m}
    else:
        for m, p in mod_to_path.items():
            imps, lines_map[m] = _file_imports_and_lines(p)
            raw_deps[m] = {imp for imp in imps if imp in mod_to_path and imp != m}

    reachable: set[str] = set()
    stack = [m for m in root_globs if m in raw_deps]
    while stack:
        u = stack.pop()
        if u in reachable:
            continue
        reachable.add(u)
        for v in raw_deps[u]:
            if v not in reachable:
                stack.append(v)

    deps = {u: raw_deps[u] & reachable for u in reachable}
    rdeps: dict[str, set[str]] = {u: set() for u in reachable}
    for u, ds in deps.items():
        for v in ds:
            rdeps[v].add(u)
    return reachable, deps, rdeps, {u: lines_map[u] for u in reachable}


def _graph_disk_cache_path(cache_key: str) -> Path:
    h = hashlib.sha256(cache_key.encode("utf-8")).hexdigest()[:16]
    return Path(tempfile.gettempdir()) / f"tbe-lean-graph-v1-{h}.marshal"


def _load_graph_disk_cache(
    cache_key: str,
    fp: str,
) -> tuple[dict[str, Path], set[str], set[str], dict[str, set[str]], dict[str, set[str]], dict[str, int]] | None:
    p = _graph_disk_cache_path(cache_key)
    try:
        raw = p.read_bytes()
        data = marshal.loads(raw)
        if not isinstance(data, tuple) or len(data) != 7 or data[0] != fp:
            return None
        _, m2p_raw, rglobs_raw, reach_raw, deps_raw, rdeps_raw, lmap = data
        m2p = {k: Path(v) for k, v in m2p_raw.items()}
        rglobs = set(rglobs_raw)
        reach = set(reach_raw)
        deps = {k: set(v) for k, v in deps_raw.items()}
        rdeps = {k: set(v) for k, v in rdeps_raw.items()}
        return m2p, rglobs, reach, deps, rdeps, dict(lmap)
    except Exception:
        return None


def _save_graph_disk_cache(
    cache_key: str,
    fp: str,
    mod_to_path: dict[str, Path],
    root_globs: set[str],
    reachable: set[str],
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    lines_map: dict[str, int],
) -> None:
    p = _graph_disk_cache_path(cache_key)
    tmp = p.with_suffix(f".marshal.tmp.{os.getpid()}")
    try:
        payload = (
            fp,
            {k: os.fspath(v) for k, v in mod_to_path.items()},
            tuple(root_globs),
            tuple(reachable),
            {k: tuple(v) for k, v in deps.items()},
            {k: tuple(v) for k, v in rdeps.items()},
            dict(lines_map),
        )
        tmp.write_bytes(marshal.dumps(payload))
        os.replace(tmp, p)
    except Exception:
        try:
            tmp.unlink(missing_ok=True)
        except Exception:
            pass


def _load_graph(
    lean_dir: Path,
    known_timings: dict[str, float] | None = None,
) -> tuple[dict[str, Path], set[str], set[str], dict[str, set[str]], dict[str, set[str]], dict[str, int]]:
    """Discover modules and build the import graph, caching unchanged large trees by stat fingerprint."""
    fp: str | None = None
    cache_key = os.fspath(lean_dir.resolve())
    if _NATIVE_STAT_FP is not None:
        lakefile = lean_dir / "lakefile.toml"
        if lakefile.is_file():
            try:
                libs, _ = _load_lake_libs(lean_dir)
                roots = [os.fspath(lakefile)]
                seen: set[str] = set()
                for lib in libs:
                    src_root = (lean_dir / lib.get("srcDir", ".")).resolve()
                    name = lib.get("name", "")
                    candidates = [src_root / name, src_root / f"{name}.lean"] if name else [src_root]
                    for cand in candidates:
                        sc = os.fspath(cand)
                        if sc not in seen and cand.exists():
                            seen.add(sc)
                            roots.append(sc)
                fp = _NATIVE_STAT_FP("lean-graph", roots)
            except OSError:
                fp = None
    if fp is not None:
        hit = _GRAPH_CACHE.get(cache_key)
        if hit is not None and hit[0] == fp:
            _, m2p, rglobs, reach, deps, rdeps, lmap = hit
            timings = known_timings or {}
            missing_lines = [m for m in reach if lmap.get(m, 0) <= 0 and m not in timings]
            if missing_lines:
                for m in missing_lines:
                    _, nl = _file_imports_and_lines(m2p[m])
                    lmap[m] = nl
            return (
                dict(m2p),
                set(rglobs),
                set(reach),
                deps,
                rdeps,
                dict(lmap),
            )
        disk_hit = _load_graph_disk_cache(cache_key, fp)
        if disk_hit is not None:
            m2p, rglobs, reach, deps, rdeps, lmap = disk_hit
            timings = known_timings or {}
            missing_lines = [m for m in reach if lmap.get(m, 0) <= 0 and m not in timings]
            if missing_lines:
                for m in missing_lines:
                    _, nl = _file_imports_and_lines(m2p[m])
                    lmap[m] = nl
            if len(_GRAPH_CACHE) >= 4:
                _GRAPH_CACHE.clear()
            _GRAPH_CACHE[cache_key] = (
                fp,
                dict(m2p),
                set(rglobs),
                set(reach),
                deps,
                rdeps,
                dict(lmap),
            )
            return (
                dict(m2p),
                set(rglobs),
                set(reach),
                deps,
                rdeps,
                dict(lmap),
            )
    mod_to_path, root_globs = _discover_modules(lean_dir)
    reachable, deps, rdeps, lines_map = _build_graph(mod_to_path, root_globs, known_timings)
    if fp is not None and len(mod_to_path) >= 100:
        if len(_GRAPH_CACHE) >= 4:
            _GRAPH_CACHE.clear()
        _GRAPH_CACHE[cache_key] = (
            fp,
            dict(mod_to_path),
            set(root_globs),
            set(reachable),
            deps,
            rdeps,
            dict(lines_map),
        )
        _save_graph_disk_cache(cache_key, fp, mod_to_path, root_globs, reachable, deps, rdeps, lines_map)
    return mod_to_path, root_globs, reachable, deps, rdeps, lines_map


def _load_timings(timings_path: Path | None) -> dict[str, float]:
    if timings_path is None or not timings_path.is_file():
        return {}
    try:
        data = json.loads(timings_path.read_text(encoding="utf-8"))
        if isinstance(data, dict):
            return {str(k): max(0.2, float(v)) for k, v in data.items()}
    except Exception:
        pass
    return {}


def _estimate_cpu(mod: str, lines: int, timings: dict[str, float]) -> float:
    """Estimated compile time in CI seconds (measured when known, else heuristic)."""
    if mod in timings:
        return timings[mod]
    if "TinyBundle" in mod:
        return max(2.0, 2.0 + lines * 0.006)
    return max(0.5, 0.8 + lines * 0.0061)


def _closure(
    seeds: set[str], deps: dict[str, set[str]], universe: set[str] | None = None
) -> set[str]:
    out: set[str] = set()
    st = [s for s in seeds if universe is None or s in universe]
    while st:
        u = st.pop()
        if u in out:
            continue
        out.add(u)
        for v in deps[u]:
            if v not in out and (universe is None or v in universe):
                st.append(v)
    return out


def _graph_index(
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]] | None = None,
) -> tuple[list[str], dict[str, int], list[list[int]], list[list[int]] | None]:
    """Cached integer index for a full ``deps`` graph (for native kernels)."""
    key = id(deps)
    hit = _GRAPH_INDEX_CACHE.get(key)
    if hit is not None and len(hit[0]) == len(deps):
        all_names, idx_of, deps_i, rdeps_i = hit
        if rdeps is not None and rdeps_i is None:
            rdeps_i = [[idx_of[v] for v in rdeps.get(u, ()) if v in idx_of] for u in all_names]
            _GRAPH_INDEX_CACHE[key] = (all_names, idx_of, deps_i, rdeps_i)
        return all_names, idx_of, deps_i, rdeps_i
    all_names = sorted(deps)
    idx_of = {u: i for i, u in enumerate(all_names)}
    deps_i = [[idx_of[v] for v in deps[u] if v in idx_of] for u in all_names]
    rdeps_i = (
        [[idx_of[v] for v in rdeps.get(u, ()) if v in idx_of] for u in all_names]
        if rdeps is not None
        else None
    )
    if len(all_names) >= 100:
        if len(_GRAPH_INDEX_CACHE) >= 8:
            _GRAPH_INDEX_CACHE.clear()
        _GRAPH_INDEX_CACHE[key] = (all_names, idx_of, deps_i, rdeps_i)
    return all_names, idx_of, deps_i, rdeps_i


def _topo_order(nodes: set[str], deps: dict[str, set[str]]) -> list[str]:
    if len(nodes) == len(deps) and len(nodes) >= 100:
        ck = (id(deps), len(nodes))
        cached = _TOPO_CACHE.get(ck)
        if cached is not None and len(cached) == len(nodes):
            return list(cached)
    if _NATIVE_TOPO_ORDER is not None and len(nodes) >= 100 and len(deps) >= len(nodes):
        all_names, idx_of, deps_i, _ = _graph_index(deps)
        if all(u in idx_of for u in nodes):
            order_i = _NATIVE_TOPO_ORDER(deps_i, [idx_of[u] for u in nodes])
            order = [all_names[i] for i in order_i]
            if len(nodes) == len(deps):
                if len(_TOPO_CACHE) >= 8:
                    _TOPO_CACHE.clear()
                _TOPO_CACHE[(id(deps), len(nodes))] = list(order)
            return order
    # (the order of a node's dependants does not matter: the heap orders the free nodes by name)
    indeg: dict[str, int] = {}
    rev: dict[str, list[str]] = defaultdict(list)
    for u in nodes:
        inside = deps[u] & nodes
        indeg[u] = len(inside)
        for v in inside:
            rev[v].append(u)
    q = sorted(u for u, d in indeg.items() if d == 0)
    heapq.heapify(q)
    order: list[str] = []
    while q:
        u = heapq.heappop(q)
        order.append(u)
        for w in rev[u]:
            indeg[w] -= 1
            if indeg[w] == 0:
                heapq.heappush(q, w)
    if len(order) != len(nodes):
        raise ValueError("Cycle detected in Lean module import graph")
    if len(nodes) == len(deps) and len(nodes) >= 100:
        if len(_TOPO_CACHE) >= 8:
            _TOPO_CACHE.clear()
        _TOPO_CACHE[(id(deps), len(nodes))] = list(order)
    return order


def _sim_4cpu(
    nodes: set[str],
    deps: dict[str, set[str]],
    cpu: dict[str, float],
    topo_rank: dict[str, int] | None = None,
) -> tuple[float, float, float]:
    """Simulate 4-core list scheduling on ``nodes`` -> ``(total_cpu, cp, wall)``."""
    if not nodes:
        return 0.0, 0.0, 0.0
    indeg: dict[str, int] = {}
    children: dict[str, list[str]] = {}
    # Set iteration varies with PYTHONHASHSEED. Even one rounding error
    # at the wall-time budget can move a module to a different worker.
    costs = [cpu[u] for u in nodes]
    tot = math.fsum(costs)
    heavy = math.fsum(c for c in costs if c >= 25.0)
    for u in nodes:
        d = 0
        for v in deps[u]:
            if v in nodes:
                d += 1
                lst = children.get(v)
                if lst is None:
                    children[v] = [u]
                else:
                    lst.append(u)
        indeg[u] = d

    if topo_rank is not None:
        order = sorted(nodes, key=topo_rank.__getitem__)
    else:
        # Any topological order gives the same remaining critical paths, so the nodes are taken
        # as they become free, with the edges collected above (not sorted as by `_topo_order`).
        left = dict(indeg)
        order = [u for u in nodes if not indeg[u]]
        for u in order:  # (grows as it is read)
            for w in children.get(u, ()):
                left[w] -= 1
                if not left[w]:
                    order.append(w)
        if len(order) != len(nodes):
            raise ValueError("Cycle detected in Lean module import graph")
    rcp: dict[str, float] = {}
    mcp = 0.0
    for u in reversed(order):
        ch = children.get(u)
        val = cpu[u] + (max(rcp[w] for w in ch) if ch else 0.0)
        rcp[u] = val
        if val > mcp:
            mcp = val

    ready: list[tuple[float, str]] = [(-rcp[u], u) for u in nodes if indeg[u] == 0]
    heapq.heapify(ready)
    running: list[tuple[float, str]] = []
    t = 0.0
    max_t = 0.0
    while ready or running:
        while ready and len(running) < 4:
            _, u = heapq.heappop(ready)
            fin = t + cpu[u]
            heapq.heappush(running, (fin, u))
            if fin > max_t:
                max_t = fin
        if not running:
            break
        t, u = heapq.heappop(running)
        done_now = [u]
        while running and running[0][0] <= t + 1e-9:
            _, u2 = heapq.heappop(running)
            done_now.append(u2)
        for du in done_now:
            ch = children.get(du)
            if ch:
                for w in ch:
                    nd = indeg[w] - 1
                    indeg[w] = nd
                    if nd == 0:
                        heapq.heappush(ready, (-rcp[w], w))

    wall = max(mcp, (tot + 0.18 * heavy) / EFF_CORES_PER_RUNNER, max_t)
    return tot, mcp, wall


def _file_is_lean_module(raw: bytes) -> bool:
    """Return True if the Lean source file opts into Lean 4's ``module`` system."""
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
        if _header_keyword(st) == b"prelude":
            continue
        return _header_keyword(st) == b"module"
    return False


def _diff_touches_public_interface(diff_text: str, new_source: str) -> bool:
    """Conservatively check whether a ``git diff -U0`` on a ``module`` file may change ``.olean``.

    Returns ``False`` only when every non-blank, non-``--`` changed line is strictly indented
    inside the ``:= by`` proof body of an existing ``theorem`` or ``lemma`` and outside block
    comments/docstrings. Any unindented edit, signature edit, ``def``/``structure``/``instance``
    edit, import/attribute/option edit, or docstring edit returns ``True``.
    """
    new_lines = new_source.splitlines()
    if not new_lines:
        return True

    in_block: list[bool] = []
    depth = 0
    for ln in new_lines:
        started_in = depth > 0
        code = ln.split("--", 1)[0]
        opens = code.count("/-")
        closes = code.count("-/")
        depth = max(0, depth + opens - closes)
        in_block.append(started_in or opens > 0 or closes > 0 or depth > 0)

    hunks: list[tuple[int, int, list[str]]] = []
    cur_start: int | None = None
    cur_count = 0
    cur_changes: list[str] = []
    for raw_ln in diff_text.splitlines():
        m = HUNK_HEADER_RE.match(raw_ln)
        if m:
            if cur_start is not None:
                hunks.append((cur_start, cur_count, cur_changes))
            cur_start = int(m.group(3))
            cur_count = int(m.group(4)) if m.group(4) is not None else 1
            cur_changes = []
            continue
        if cur_start is None:
            continue
        if raw_ln.startswith(("+++ ", "--- ")):
            continue
        if raw_ln.startswith(("+", "-")):
            cur_changes.append(raw_ln[1:])
    if cur_start is not None:
        hunks.append((cur_start, cur_count, cur_changes))

    if not hunks:
        return False

    for new_start, new_count, changes in hunks:
        sig_changes = []
        for text in changes:
            st = text.strip()
            if not st or st.startswith("--"):
                continue
            sig_changes.append(text)
        if not sig_changes:
            continue

        for text in sig_changes:
            if not text[0].isspace():
                return True
            if "/-" in text or "-/" in text:
                return True
            st = text.strip()
            if st == "end" or st.startswith(INTERFACE_LINE_PREFIXES):
                return True

        # Check block comments over the touched lines in the new file.
        if new_count > 0:
            lo = max(0, new_start - 1)
            hi = min(len(new_lines), lo + new_count)
            if any(in_block[i] for i in range(lo, hi)):
                return True
            scan_before = lo
        else:
            # Pure deletion right after 1-based line `new_start`.
            scan_before = min(len(new_lines), max(0, new_start))
            if scan_before > 0 and in_block[scan_before - 1]:
                return True

        # Find the nearest preceding unindented non-comment declaration header.
        header_idx: int | None = None
        for j in range(scan_before - 1, -1, -1):
            if in_block[j]:
                continue
            ln = new_lines[j]
            st = ln.strip()
            if not st or st.startswith("--"):
                continue
            if not ln[0].isspace():
                header_idx = j
                break
        if header_idx is None:
            return True

        header = new_lines[header_idx].strip()
        if not THEOREM_HEADER_RE.match(header):
            return True

        # Require `:= by` strictly above the hunk inside this theorem/lemma.
        has_proof_by = False
        for j in range(header_idx, scan_before):
            if in_block[j]:
                continue
            code = new_lines[j].split("--", 1)[0]
            if PROOF_BY_RE.search(code):
                has_proof_by = True
                break
        if not has_proof_by:
            return True

    return False


def estimate_warm_rebuild(
    lean_dir: Path,
    base_ref: str,
    head_ref: str = "HEAD",
    *,
    timings_path: Path | None = DEFAULT_TIMINGS_PATH,
    max_direct_files: int = COLD_MAX_DIRECT_FILES,
    max_impacted_modules: int = COLD_MAX_IMPACTED_MODULES,
    max_wall_s: float = COLD_MAX_WALL_S,
    repo_root: Path | None = None,
) -> dict:
    """Estimate warm single-runner rebuild cost vs ``base_ref`` and decide cold vs warm mode.

    Accounts for both directly changed ``.lean`` files and their transitive downstream
    reverse-dependency closure (for edits that may change a module's public ``.olean``),
    so a small PR touching a high-fanout interface routes to the parallel cold sharder
    instead of stalling on a single warm runner.
    """
    lean_dir = lean_dir.resolve()
    root = repo_root.resolve() if repo_root is not None else lean_dir.parent
    diff_out = subprocess.check_output(
        ["git", "diff", "--no-renames", "--name-status", base_ref, head_ref, "--", "lean/"],
        cwd=root,
        text=True,
    )
    changed_entries: list[tuple[str, str]] = []
    for ln in diff_out.splitlines():
        if not ln.strip():
            continue
        parts = ln.split("\t", 1)
        if len(parts) != 2:
            continue
        status, rel_path = parts[0].strip(), parts[1].strip()
        if not rel_path.endswith(".lean"):
            continue
        if rel_path.startswith(("lean/Textbooks/", "lean/vendor/")) or "/Wip/" in rel_path:
            continue
        changed_entries.append((status, rel_path))

    if not changed_entries:
        return {
            "cold": False,
            "reasons": [],
            "direct_files": 0,
            "direct_modules": 0,
            "interface_modules": 0,
            "impacted_modules": 0,
            "est_cpu_s": 0.0,
            "est_cp_s": 0.0,
            "est_wall_s": 0.0,
            "top_fanout": [],
        }

    mod_to_path, root_globs, reachable, deps, rdeps, lines_map = _load_graph(lean_dir)
    path_to_mod = {p: m for m, p in mod_to_path.items()}
    timings = _load_timings(timings_path)

    direct_mods: set[str] = set()
    interface_mods: set[str] = set()
    for status, rel_path in changed_entries:
        abs_p = (root / rel_path).resolve()
        mod = path_to_mod.get(abs_p)
        if mod is None:
            # Fallback if any symlink caused mod_to_path paths to differ from resolved abs_p.
            path_to_mod = {p.resolve(): m for m, p in mod_to_path.items()}
            mod = path_to_mod.get(abs_p)
        if mod is None or mod not in reachable:
            continue
        direct_mods.add(mod)
        if status.startswith("M"):
            raw = abs_p.read_bytes()
            if _file_is_lean_module(raw):
                file_diff = subprocess.check_output(
                    ["git", "diff", "-U0", "--no-renames", base_ref, head_ref, "--", rel_path],
                    cwd=root,
                    text=True,
                )
                if _diff_touches_public_interface(file_diff, raw.decode("utf-8", errors="replace")):
                    interface_mods.add(mod)
                else:
                    # Proof-body-only edits still invalidate direct `import all` callers.
                    for caller in rdeps.get(mod, ()):
                        caller_raw = mod_to_path[caller].read_bytes()
                        for ln in caller_raw.splitlines():
                            am = IMPORT_ALL_LINE_RE.match(ln)
                            if am and am.group(1).decode("ascii") == mod:
                                interface_mods.add(caller)
                                break
            else:
                interface_mods.add(mod)
        else:
            interface_mods.add(mod)

    impacted = set(direct_mods) | _closure(interface_mods, rdeps, universe=reachable)
    cpu = {u: _estimate_cpu(u, lines_map[u], timings) for u in impacted}
    tot_cpu, cp_s, wall_s = _sim_4cpu(impacted, deps, cpu)

    fanout_list: list[tuple[int, str]] = []
    for m in interface_mods:
        down = len(_closure({m}, rdeps, universe=reachable)) - 1
        if down > 0:
            fanout_list.append((down, m))
    fanout_list.sort(reverse=True)

    reasons: list[str] = []
    if len(changed_entries) >= max_direct_files:
        reasons.append(f"{len(changed_entries)} changed .lean files >= {max_direct_files}")
    if len(impacted) >= max_impacted_modules:
        reasons.append(f"{len(impacted)} impacted modules >= {max_impacted_modules}")
    if wall_s >= max_wall_s:
        reasons.append(f"est single-runner wall {wall_s:.0f}s >= {max_wall_s:.0f}s")

    return {
        "cold": bool(reasons),
        "reasons": reasons,
        "direct_files": len(changed_entries),
        "direct_modules": len(direct_mods),
        "interface_modules": len(interface_mods),
        "impacted_modules": len(impacted),
        "est_cpu_s": round(tot_cpu, 1),
        "est_cp_s": round(cp_s, 1),
        "est_wall_s": round(wall_s, 1),
        "top_fanout": [{"module": m, "downstream": d} for d, m in fanout_list[:5]],
    }


def _compute_merge_set(
    all_mods: set[str], rdeps: dict[str, set[str]]
) -> tuple[set[str], set[str]]:
    """Return ``(main_pool, base_merge_set)``."""
    merge_seeds = {m for m in all_mods if m in MERGE_SEED_EXACT}
    if not merge_seeds and "TopologyByExample" in all_mods:
        merge_seeds = {"TopologyByExample"}
    merge_set: set[str] = set()
    st = list(merge_seeds)
    while st:
        u = st.pop()
        if u in merge_set:
            continue
        merge_set.add(u)
        for w in rdeps[u]:
            st.append(w)

    main_pool = all_mods - merge_set
    if not main_pool:
        main_pool = set(all_mods)
        merge_set = set()
    return main_pool, merge_set


def _compute_silo_set(
    main_pool: set[str],
    base_merge_set: set[str],
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
    num_workers: int,
    *,
    prefixes: tuple[str, ...] = SILO_PREFIXES,
) -> tuple[set[str], set[str]]:
    """Identify an isolated barrier-free silo (e.g. ``HSFormal + TauCeti``) if viable.

    Returns ``(silo_mods, effective_merge_set)``. Any tiny consumers of ``silo_mods``
    outside the silo are moved to ``effective_merge_set`` so wave workers never wait
    on the silo worker.
    """
    if num_workers < 6:
        return set(), set(base_merge_set)
    silo_cand = {m for m in main_pool if m.startswith(prefixes)}
    if len(silo_cand) < 20:
        return set(), set(base_merge_set)
    ext_deps = {v for m in silo_cand for v in deps[m] if v not in silo_cand}
    if ext_deps:
        return set(), set(base_merge_set)

    # The plane library reuses the original TauCeti homology and analysis
    # modules. Waves own those sources and their dependencies. Lake also builds
    # any of them missing after wave 0 on the Hilbert–Smith worker, so neither
    # branch waits for the other and each artifact still has a single owner.
    shared = {
        m for m in silo_cand
        if m.startswith("TauCeti.") and any(w.startswith("TauCetiPlane.") for w in rdeps[m])
    }
    if shared:
        silo_cand -= _closure(shared, deps, silo_cand)
        if len(silo_cand) < 20:
            return set(), set(base_merge_set)

    consumers: set[str] = set()
    st = [w for m in silo_cand for w in rdeps[m] if w not in silo_cand]
    while st:
        u = st.pop()
        if u in consumers:
            continue
        consumers.add(u)
        for w in rdeps[u]:
            if w not in consumers:
                st.append(w)

    extra_merge = consumers - base_merge_set
    if len(extra_merge) > 10:
        return set(), set(base_merge_set)
    eff_merge = base_merge_set | consumers
    _, _, mw = _sim_4cpu(eff_merge, deps, cpu)
    if mw > 25.0:
        return set(), set(base_merge_set)
    return silo_cand, eff_merge


def _compute_silo_groups(
    main_pool: set[str],
    base_merge_set: set[str],
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
    num_workers: int,
) -> tuple[list[set[str]], set[str]]:
    """Identify 1 or 2 independent barrier-free silos (``HSFormal`` and ``VaughtConjecture``).

    Returns ``(silo_groups, effective_merge_set)``. Each group has zero external
    dependencies and only tiny merge-root consumers. A second silo is enabled when
    ``num_workers >= 10`` so ``>= 8`` workers remain for the main wave pool.
    """
    hs_mods, eff_merge = _compute_silo_set(
        main_pool, base_merge_set, deps, rdeps, cpu, num_workers, prefixes=SILO_PREFIXES
    )
    if not hs_mods:
        return [], set(base_merge_set)
    groups: list[set[str]] = [hs_mods]
    if num_workers >= 10 and SILO_EXTRA_PREFIXES:
        rem_pool = main_pool - hs_mods - (eff_merge - base_merge_set)
        vg_mods, vg_merge = _compute_silo_set(
            rem_pool, eff_merge, deps, rdeps, cpu, num_workers - 1, prefixes=SILO_EXTRA_PREFIXES
        )
        if vg_mods and not (vg_mods & hs_mods):
            groups.append(vg_mods)
            eff_merge = vg_merge
    return groups, eff_merge


def _assign_silo_workers(
    worker_ids: list[str],
    speed_by_w: dict[str, float],
    silo_rems: list[set[str]],
    rem_wave_cpu: float,
    deps: dict[str, set[str]],
    cpu: dict[str, float],
    w0_done: set[str],
) -> list[tuple[str, set[str]]]:
    """Assign each barrier-free silo to the slowest remaining VM that finishes safely in time.

    Assigning lighter silos first (e.g. ``VaughtConjecture`` ~260s @ 1.0x) places the
    slowest ~1.25-1.30x VM on the lighter silo, removes that slow VM from every wave
    barrier, and keeps the fastest 0.59-0.78x VMs in the wave pool for heavy modules.
    """
    non_empty = [s for s in silo_rems if s]
    if not non_empty:
        return []
    n_wave = max(1, len(worker_ids) - len(non_empty))
    avg_s = math.fsum(speed_by_w[w] for w in worker_ids) / max(len(worker_ids), 1)
    est_waves = (
        (rem_wave_cpu * 1.16) / (n_wave * EFF_CORES_PER_RUNNER) * avg_s
        + 70.0
    )
    margin = max(55.0, est_waves * 0.14)
    cap = est_waves - margin

    # Order lighter silos first so the slowest VM absorbs the lighter silo while heavy
    # silos (e.g. HSFormal ~470s @ 1.0x) get the fastest VM and never block Merge.
    scored = []
    for idx, s in enumerate(non_empty):
        _, _, s_1x = _sim_4cpu(_closure(s, deps) - w0_done, deps, cpu)
        scored.append((s_1x, idx, s))
    scored.sort(key=lambda item: (item[0], item[1]))

    avail = list(worker_ids)
    chosen_by_idx: dict[int, tuple[str, set[str]]] = {}
    for eff_1x, idx, s in scored:
        safe = [w for w in avail if eff_1x * speed_by_w[w] <= cap]
        if safe:
            w = max(safe, key=lambda wid: (speed_by_w[wid], wid))
        else:
            w = min(avail, key=lambda wid: (speed_by_w[wid], wid))
        avail.remove(w)
        chosen_by_idx[idx] = (w, s)

    return [chosen_by_idx[i] for i in range(len(non_empty))]


def _plan_silos(plan: dict) -> list[dict]:
    """Return all silo info records from a plan (supporting both ``silos`` and legacy ``silo``)."""
    silos = plan.get("silos")
    if isinstance(silos, list):
        return [s for s in silos if isinstance(s, dict) and s.get("shard_id")]
    silo_info = plan.get("silo")
    if isinstance(silo_info, dict) and silo_info.get("shard_id"):
        return [silo_info]
    return []


def _pick_silo_worker(
    worker_ids: list[str],
    speed_by_w: dict[str, float],
    silo_rem: set[str],
    rem_wave_cpu: float,
    deps: dict[str, set[str]],
    cpu: dict[str, float],
) -> str:
    """Pick the slowest worker that still finishes ``silo_rem`` safely before waves end.

    Keeping the absolute fastest VM(s) in the wave pool boosts multi-wave throughput
    and shortens the main critical path instead of letting the fastest VM sit idle
    after finishing the silo early.
    """
    if not silo_rem:
        return min(worker_ids, key=lambda w: (speed_by_w[w], w))
    _, _, silo_1x = _sim_4cpu(silo_rem, deps, cpu)
    n_wave = max(1, len(worker_ids) - 1)
    avg_s = math.fsum(speed_by_w[w] for w in worker_ids) / max(len(worker_ids), 1)
    est_waves = (rem_wave_cpu * 1.18) / (n_wave * EFF_CORES_PER_RUNNER) * avg_s + 55.0
    margin = max(40.0, est_waves * 0.12)
    cap = est_waves - margin
    safe = [w for w in worker_ids if silo_1x * speed_by_w[w] <= cap]
    if safe:
        return max(safe, key=lambda w: (speed_by_w[w], w))
    return min(worker_ids, key=lambda w: (speed_by_w[w], w))


def _ordered_targets(
    nodes: set[str],
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
) -> list[str]:
    """Order sink targets longest-in-shard-CP first so Lake starts heavy chains at t=0."""
    if not nodes:
        return []
    # fcp[u] depends only on the DAG, not on which topological order is used, so plain Kahn's
    # algorithm (no heap) gives the exact same forward critical paths as _topo_order.
    indeg: dict[str, int] = {}
    rev: dict[str, list[str]] = {}
    sinks: list[str] = []
    for u in nodes:
        d = 0
        for v in deps[u]:
            if v in nodes:
                d += 1
                lst = rev.get(v)
                if lst is None:
                    rev[v] = [u]
                else:
                    lst.append(u)
        indeg[u] = d
    order = [u for u, d in indeg.items() if d == 0]
    for u in order:
        ch = rev.get(u)
        if ch:
            for w in ch:
                nd = indeg[w] - 1
                indeg[w] = nd
                if nd == 0:
                    order.append(w)
        else:
            sinks.append(u)
    if len(order) != len(nodes):
        raise ValueError("Cycle detected in Lean module import graph")
    fcp: dict[str, float] = {}
    for u in order:
        best = 0.0
        for v in deps[u]:
            fv = fcp.get(v)
            if fv is not None and fv > best:
                best = fv
        fcp[u] = cpu[u] + best
    sinks.sort(key=lambda u: (-fcp[u], -cpu[u], u))
    return sinks


def _make_silo_record(
    silo_worker: str,
    silo_mods: set[str],
    speed: float,
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
    w0_done: set[str],
) -> dict:
    """Build the shard record for a barrier-free silo worker."""
    built = _closure(silo_mods, deps) - w0_done
    targets = _ordered_targets(built, deps, rdeps, cpu)
    tot, mcp, wall = _sim_4cpu(built, deps, cpu)
    ups = sorted(silo_mods)
    return {
        "id": f"silo-{silo_worker}",
        "wave": "silo",
        "wave_index": -1,
        "worker": silo_worker,
        "targets": targets,
        "build_count": len(built),
        "shared_inputs": sorted(built - silo_mods),
        "upload_modules": ups,
        "upload_count": len(ups),
        "lint_modules": [],
        "lint_count": 0,
        "est_cpu_s": round(tot, 1),
        "est_cp_s": round(mcp, 1),
        "est_wall_s": round(wall * speed, 1),
        "vm_speed": round(speed, 4),
    }


def _pack_wave_cp_first(
    rem: set[str],
    done: set[str],
    speeds: list[float],
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
    rcp: dict[str, float],
    *,
    budget: float,
    max_dup: float,
    eff_cores: float = EFF_CORES_PER_RUNNER,
    topo_rank: dict[str, int] | None = None,
) -> tuple[list[set[str]], set[str]]:
    """Pack one wave using critical-path-first bounded-overlap scheduling."""
    if (
        _NATIVE_PACK_WAVE is not None
        and eff_cores == EFF_CORES_PER_RUNNER
        and topo_rank is None
        and len(rem) >= 100
        and len(deps) >= len(rem)
    ):
        all_names, idx_of, deps_i, rdeps_i = _graph_index(deps, rdeps)
        assert rdeps_i is not None
        if all(u in idx_of for u in rem) and all(u in idx_of for u in done):
            cpu_i = [float(cpu.get(u, 0.0)) for u in all_names]
            rcp_i = [float(rcp.get(u, 0.0)) for u in all_names]
            rem_i = [idx_of[u] for u in rem]
            done_i = [idx_of[u] for u in done]
            wn_i, wd_i = _NATIVE_PACK_WAVE(
                deps_i, rdeps_i, cpu_i, rcp_i, rem_i, done_i,
                [float(s) for s in speeds], float(budget), float(max_dup),
            )
            return [{all_names[x] for x in w} for w in wn_i], {all_names[x] for x in wd_i}
    if topo_rank is None:
        topo_rank = {u: idx for idx, u in enumerate(_topo_order(rem, deps))}
    k = len(speeds)
    wnodes: list[set[str]] = [set() for _ in range(k)]
    wcpu: list[float] = [0.0] * k
    wheavy: list[float] = [0.0] * k
    wfcp: list[dict[str, float]] = [{} for _ in range(k)]
    wmax_cp: list[float] = [0.0] * k
    owner: dict[str, int] = {}
    # The keys the workers are ordered by for a module with no unbuilt dependency (heavy, and
    # not), kept per worker and remade when its load changes rather than at every comparison.
    heavy_key: list[tuple] = []
    light_key: list[tuple] = []

    def rekey(i: int) -> None:
        load = round(max(wmax_cp[i], wcpu[i] / eff_cores) * speeds[i])
        heavy_key[i] = (wmax_cp[i] >= 28.0, speeds[i], load, i)
        light_key[i] = (load, speeds[i], i)

    for i in range(k):
        heavy_key.append(())
        light_key.append(())
        rekey(i)

    unbuilt: dict[str, set[str]] = {u: set(deps[u] - done) for u in rem}
    in_wave_rem: set[str] = set(rem)

    pq: list[tuple[float, float, str]] = [
        (-rcp[u], -cpu[u], u) for u in rem if not unbuilt[u]
    ]
    heapq.heapify(pq)
    in_pq: set[str] = {u for _, _, u in pq}

    while pq:
        _, _, u = heapq.heappop(pq)
        if u not in in_wave_rem:
            continue
        if any(v not in owner for v in unbuilt[u]):
            continue
        req_owners = {owner[v] for v in unbuilt[u]}

        if len(req_owners) > 1:
            if max_dup <= 0.0:
                continue
            best_cand = None
            for i in sorted(req_owners, key=lambda idx: (speeds[idx], idx)):
                missing = _closure(unbuilt[u], deps, rem) - wnodes[i]
                if any(x not in owner for x in missing):
                    continue
                dup_cost = math.fsum(cpu[x] for x in missing)
                if dup_cost > max_dup:
                    continue
                if ((wcpu[i] + dup_cost + cpu[u]) / eff_cores) * speeds[i] > budget:
                    continue
                _, _, est_w = _sim_4cpu(wnodes[i] | missing | {u}, deps, cpu, topo_rank)
                est_w *= speeds[i]
                if est_w <= budget:
                    sc = (dup_cost * speeds[i], est_w, i)
                    if best_cand is None or sc < best_cand[0]:
                        best_cand = (sc, i, missing)
            if best_cand is None:
                continue
            _, i, missing = best_cand
            for x in sorted(missing | {u}, key=topo_rank.__getitem__):
                if x not in wnodes[i]:
                    wnodes[i].add(x)
                    wcpu[i] += cpu[x]
                    if cpu[x] >= 25.0:
                        wheavy[i] += cpu[x]
                    xf = cpu[x] + max(
                        (wfcp[i][v] for v in deps[x] if v in wfcp[i]), default=0.0
                    )
                    wfcp[i][x] = xf
                    wmax_cp[i] = max(wmax_cp[i], xf)
            rekey(i)
            owner[u] = i
            in_wave_rem.remove(u)
        else:
            if len(req_owners) == 1:
                cand_workers = [next(iter(req_owners))]
            elif cpu[u] >= 28.0:
                cand_workers = sorted(range(k), key=heavy_key.__getitem__)
            else:
                cand_workers = sorted(range(k), key=light_key.__getitem__)

            chosen = None
            for i in cand_workers:
                uf = cpu[u] + max((wfcp[i][v] for v in unbuilt[u]), default=0.0)
                ncp = max(wmax_cp[i], uf)
                ncpu = wcpu[i] + cpu[u]
                nw = max(ncp, ncpu / eff_cores) * speeds[i]
                if nw <= budget:
                    # Near budget cap, verify exact 4-CPU schedule to prevent chain-shape stragglers.
                    if nw > budget * 0.85 and len(wnodes[i]) >= 4:
                        # The simulated wall lies between ``eff`` and ``bound`` (a greedy schedule
                        # on m cores ends by total/m + (1 - 1/m) * critical path), so simulate
                        # only where those do not decide.
                        eff = (ncpu + 0.18 * (wheavy[i] + (cpu[u] if cpu[u] >= 25.0 else 0.0))
                               ) / EFF_CORES_PER_RUNNER
                        if eff * speeds[i] > budget + 1e-6:
                            continue
                        bound = max(ncp, eff, ncpu / 4 + 0.75 * ncp)
                        if bound * speeds[i] > budget - 1e-6:
                            _, _, sim_w = _sim_4cpu(wnodes[i] | {u}, deps, cpu, topo_rank)
                            if sim_w * speeds[i] > budget:
                                continue
                    chosen = (i, uf, ncp, ncpu)
                    break

            if chosen is None and len(req_owners) == 0:
                empty_workers = [
                    i for i in sorted(range(k), key=lambda j: (speeds[j], j)) if not wnodes[i]
                ]
                if empty_workers:
                    i = empty_workers[0]
                    uf = cpu[u]
                    chosen = (i, uf, uf, cpu[u])

            if chosen is None:
                continue

            i, uf, ncp, ncpu = chosen
            wnodes[i].add(u)
            owner[u] = i
            wfcp[i][u] = uf
            wmax_cp[i] = ncp
            wcpu[i] = ncpu
            rekey(i)
            if cpu[u] >= 25.0:
                wheavy[i] += cpu[u]
            in_wave_rem.remove(u)

        for w in rdeps[u]:
            if w in in_wave_rem and w not in in_pq and all(v in owner for v in unbuilt[w]):
                if max_dup > 0.0 or len({owner[v] for v in unbuilt[w]}) <= 1:
                    heapq.heappush(pq, (-rcp[w], -cpu[w], w))
                    in_pq.add(w)

    if not owner:
        for u in sorted((x for x in rem if not unbuilt[x]), key=lambda x: (-rcp[x], x)):
            i = min(range(k), key=lambda j: (wcpu[j] * speeds[j], speeds[j], j))
            wnodes[i].add(u)
            owner[u] = i
            wcpu[i] += cpu[u]

    return wnodes, set(owner.keys())


def _assign_disjoint_owners(
    shards: list[dict],
    already_owned: set[str],
    cpu: dict[str, float],
) -> set[str]:
    """Assign each newly built module in ``shards`` to one canonical upload owner."""
    owned = set(already_owned)
    owner_load: dict[str, float] = {s["id"]: 0.0 for s in shards}
    shard_uploads: dict[str, list[str]] = {s["id"]: [] for s in shards}

    builders: dict[str, list[str]] = defaultdict(list)
    for s in shards:
        for m in s["_nodes"]:
            if m not in owned:
                builders[m].append(s["id"])

    ordered_mods = sorted(
        builders.keys(),
        key=lambda m: (len(builders[m]), -cpu[m], m),
    )
    for m in ordered_mods:
        b = builders[m]
        chosen = b[0]
        if len(b) > 1:
            best_load = owner_load[chosen]
            for sid in b[1:]:
                ld = owner_load[sid]
                if ld < best_load or (ld == best_load and sid < chosen):
                    best_load = ld
                    chosen = sid
        shard_uploads[chosen].append(m)
        owner_load[chosen] += cpu[m]
        owned.add(m)

    for s in shards:
        ups = sorted(shard_uploads[s["id"]])
        s["upload_modules"] = ups
        s["upload_count"] = len(ups)
        s["lint_modules"] = []
        s["lint_count"] = 0

    return owned


def _make_wave_records(
    wi: int,
    worker_ids: list[str],
    wnodes: list[set[str]],
    speeds: list[float],
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
) -> list[dict]:
    """Build shard records for wave ``wi`` from per-worker node sets."""
    if _NATIVE_WAVE_RECORDS is not None:
        nonempty = [(i, nodes) for i, nodes in enumerate(wnodes) if nodes]
        if not nonempty:
            return []
        all_names, idx_of, deps_i, _ = _graph_index(deps, rdeps)
        cpu_key = (id(deps), id(cpu), len(cpu))
        cpu_i = _CPU_INDEX_CACHE.get(cpu_key)
        if cpu_i is None or len(cpu_i) != len(all_names):
            cpu_i = [float(cpu.get(u, 0.0)) for u in all_names]
            if len(_CPU_INDEX_CACHE) >= 16:
                _CPU_INDEX_CACHE.clear()
            _CPU_INDEX_CACHE[cpu_key] = cpu_i
        try:
            shards_i = [[idx_of[u] for u in nodes] for _, nodes in nonempty]
        except KeyError:
            shards_i = None
        if shards_i is not None:
            metrics = _NATIVE_WAVE_RECORDS(deps_i, cpu_i, shards_i)
            records: list[dict] = []
            for (i, nodes), (t_idx, tot, mcp, wall) in zip(nonempty, metrics):
                wid = worker_ids[i]
                eff_wall = wall * speeds[i]
                records.append({
                    "id": f"w{wi}-{wid}",
                    "wave": f"w{wi}",
                    "wave_index": wi,
                    "worker": wid,
                    "targets": [all_names[u] for u in t_idx],
                    "build_count": len(nodes),
                    "est_cpu_s": round(tot, 1),
                    "est_cp_s": round(mcp, 1),
                    "est_wall_s": round(eff_wall, 1),
                    "vm_speed": round(speeds[i], 4),
                    "_nodes": nodes,
                })
            return records
    records = []
    for i, nodes in enumerate(wnodes):
        if not nodes:
            continue
        wid = worker_ids[i]
        targets = _ordered_targets(nodes, deps, rdeps, cpu)
        tot, mcp, wall = _sim_4cpu(nodes, deps, cpu)
        eff_wall = wall * speeds[i]
        records.append({
            "id": f"w{wi}-{wid}",
            "wave": f"w{wi}",
            "wave_index": wi,
            "worker": wid,
            "targets": targets,
            "build_count": len(nodes),
            "est_cpu_s": round(tot, 1),
            "est_cp_s": round(mcp, 1),
            "est_wall_s": round(eff_wall, 1),
            "vm_speed": round(speeds[i], 4),
            "_nodes": nodes,
        })
    return records


def _early_check_targets(lean_dir: Path) -> set[str]:
    """Modules needed by Merge's early wave-wait checks or wide fanout leaves."""
    targets = {
        "TopologyByExample.Crosswalk.AssertDecl",
        "TopologyByExample.Slices.S1.Complete",
        "TopologyByExample.Axioms.Independence.PFA",
        "TopologyByExample.ForbiddenTriples.Generated.Rules",
    }
    p = lean_dir.resolve().parent / "tools" / "study_inputs.lean"
    if p.is_file():
        targets.update(
            re.findall(
                r"^\s*import\s+(TopologyByExample\.[A-Za-z0-9_.]+)",
                p.read_text(encoding="utf-8"),
                re.M,
            )
        )
    return targets


def _apply_early_check_boost(
    rcp: dict[str, float],
    nodes: set[str],
    deps: dict[str, set[str]],
    lean_dir: Path,
    boost: float = 60.0,
) -> dict[str, float]:
    """Boost priority of ancestors of Merge's early checks so they finish by Waves 2-4."""
    targets = _early_check_targets(lean_dir) & nodes
    if not targets:
        return rcp
    boosted = dict(rcp)
    for u in _closure(targets, deps, nodes):
        boosted[u] = boosted.get(u, 0.0) + boost
    return boosted


def _wave_budgets(rem_cpu: float, speeds: list[float], rem_slots: int) -> tuple[list[float], float]:
    """The wave budgets which the auto-tuner tries, and the budget of the fallback.

    The number of budgets is fixed, and the largest allows at least 50% above an even split for
    duplicated dependencies and uneven packing. Both planners take these values as they are.
    """
    workers = max(1, len(speeds))
    even_split = rem_cpu / (EFF_CORES_PER_RUNNER * workers * rem_slots)
    scale = max(1.0, 1.5 * even_split / TUNE_BUDGETS_S[-1]) * (sum(speeds) / workers)
    return [round(b * scale, 1) for b in TUNE_BUDGETS_S], round(90.0 * scale, 1)


def _plan_remaining_waves(
    rem0: set[str],
    done0: set[str],
    base_merge_set: set[str],
    worker_ids: list[str],
    speeds: list[float],
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
    rcp: dict[str, float],
    *,
    start_wave: int,
    max_waves: int,
    silo_rejoin_candidates: list[tuple[str, float, float]] | None = None,
    elapsed_before_start: float = 0.0,
) -> tuple[list[tuple[list[set[str]], set[str]]], set[str], dict]:
    """Auto-tune Waves ``start_wave .. W-1`` (up to ``max_waves`` total) for live ``speeds``."""
    if not rem0:
        return [], set(), {"mode": "empty_tail", "budget_s": 0.0, "md1": 0.0, "md": 0.0}

    rem_slots = max(1, max_waves - start_wave)
    # `fsum` does not depend on the order of the set, so all workers agree across hash seeds.
    budgets, fallback_b = _wave_budgets(math.fsum(cpu[m] for m in rem0), speeds, rem_slots)

    if _NATIVE_PLAN_WAVES is not None:
        all_set = rem0 | done0 | base_merge_set
        if len(deps) >= len(all_set) and all_set <= deps.keys():
            all_names, idx_of, deps_i, rdeps_i = _graph_index(deps, rdeps)
            assert rdeps_i is not None
        else:
            all_names = sorted(all_set)
            idx_of = {u: i for i, u in enumerate(all_names)}
            deps_i = [[idx_of[v] for v in deps.get(u, ()) if v in idx_of] for u in all_names]
            rdeps_i = [[idx_of[v] for v in rdeps.get(u, ()) if v in idx_of] for u in all_names]
        cpu_i = [float(cpu.get(u, 0.0)) for u in all_names]
        rcp_i = [float(rcp.get(u, 0.0)) for u in all_names]
        rem0_i = [idx_of[u] for u in rem0]
        done0_i = [idx_of[u] for u in done0]
        base_merge_i = [idx_of[u] for u in base_merge_set]
        rejoin_cands = list(silo_rejoin_candidates or ())
        (
            raw_waves,
            raw_extra,
            mode,
            budget_s,
            md1,
            md,
            est_score,
            rejoin_pairs,
            wave_rosters,
        ) = _NATIVE_PLAN_WAVES(
            deps_i,
            rdeps_i,
            cpu_i,
            rcp_i,
            rem0_i,
            done0_i,
            base_merge_i,
            list(worker_ids),
            [float(s) for s in speeds],
            start_wave,
            max_waves,
            budgets,
            fallback_b,
            rejoin_cands,
            float(elapsed_before_start),
        )
        waves_out = [
            ([{all_names[x] for x in w} for w in wn], {all_names[x] for x in wd})
            for wn, wd in raw_waves
        ]
        extra_merge = {all_names[x] for x in raw_extra}
        meta: dict = {"mode": mode, "budget_s": budget_s}
        if mode != "cp_first_fallback":
            meta["md1"] = md1
            meta["md"] = md
        if est_score is not None:
            meta["est_rem_score_s"] = est_score
        if rejoin_pairs:
            meta["silo_rejoin"] = dict(rejoin_pairs)
            meta["_wave_rosters"] = wave_rosters
        return waves_out, extra_merge, meta

    _, _, base_mw = _sim_4cpu(base_merge_set, deps, cpu)

    if len(rem0) <= 25 or rem_slots == 1:
        wn, wd = _pack_wave_cp_first(
            rem0, done0, speeds, deps, rdeps, cpu, rcp, budget=1e9, max_dup=45.0
        )
        leftover = rem0 - wd
        return [(wn, wd)], leftover, {"mode": "single_tail", "budget_s": 0.0, "md1": 45.0, "md": 45.0}

    def pack_budget(budget: float, *, fallback: bool = False) -> tuple | None:
        # Even when no tuned budget fits, keep the clock and returning workers in sync.
        md1, md = (80.0, 80.0) if fallback else (24.0, 36.0)
        rem = set(rem0)
        done = set(done0)
        waves_out: list[tuple[list[set[str]], set[str]]] = []
        wave_rosters: list[tuple[list[str], list[float]]] = []
        rejoin_map: dict[str, int] = {}
        tot_wall = 0.0
        t_start = elapsed_before_start
        extra_merge: set[str] = set()

        for wi in range(start_wave, max_waves):
            if not rem:
                break
            # Fold a tiny residual tail (<= 25 modules, <= 14s on Merge) so a handful of
            # small leaves never triggers an extra 22s+ wave sync barrier.
            if not fallback and len(rem) <= 25:
                _, _, mw_cand = _sim_4cpu(rem | base_merge_set, deps, cpu)
                if mw_cand <= max(14.0, base_mw + 8.0):
                    extra_merge = set(rem)
                    rem = set()
                    break

            cur_workers = list(worker_ids)
            cur_speeds = list(speeds)
            if silo_rejoin_candidates and wi >= 6:
                for sw, sw_sp, est_fin in silo_rejoin_candidates:
                    if sw in rejoin_map:
                        cur_workers.append(sw)
                        cur_speeds.append(sw_sp)
                    elif wi == 6 and est_fin + 25.0 <= t_start:
                        rejoin_map[sw] = wi
                        cur_workers.append(sw)
                        # Give a rejoining silo worker ~17% headroom on its first wave to
                        # absorb catching up on earlier waves' artifacts cleanly.
                        cur_speeds.append(round(sw_sp * 1.20, 4))

            wn, wd = _pack_wave_cp_first(
                rem,
                done,
                cur_speeds,
                deps,
                rdeps,
                cpu,
                rcp,
                budget=1e9 if fallback and wi == max_waves - 1 else budget,
                max_dup=(md1 if wi == 1 else md),
            )
            walls = [
                cur_speeds[i] * _sim_4cpu(wn[i], deps, cpu)[2]
                for i in range(len(cur_workers))
                if wn[i]
            ]
            w_wall = max(walls, default=0.0)
            tot_wall += w_wall
            t_start += w_wall + SYNC_OVERHEAD_S
            waves_out.append((wn, wd))
            wave_rosters.append((cur_workers, cur_speeds))
            done |= wd
            rem -= wd

        if rem and not fallback:
            return None
        if fallback:
            score = 0.0  # No comparison is needed if the grid was exhausted.
            extra_merge = rem
            meta = {"mode": "cp_first_fallback", "budget_s": budget}
        else:
            sync = len(waves_out) * SYNC_OVERHEAD_S
            _, _, mw_tot = _sim_4cpu(extra_merge | base_merge_set, deps, cpu)
            score = tot_wall + sync + max(0.0, mw_tot - base_mw)
            meta = {
                "mode": "cp_first_autotune",
                "budget_s": budget,
                "md1": md1,
                "md": md,
                "est_rem_score_s": round(score, 1),
            }
        if rejoin_map:
            meta["silo_rejoin"] = rejoin_map
            meta["_wave_rosters"] = wave_rosters
        return score, waves_out, extra_merge, meta

    best = None
    for budget in budgets:
        candidate = pack_budget(budget)
        if candidate is not None and (best is None or candidate[0] < best[0]):
            best = candidate
    if best is None:
        best = pack_budget(fallback_b, fallback=True)
        assert best is not None
    _, waves_out, extra_merge, meta = best
    return waves_out, extra_merge, meta


def _assemble_plan(
    *,
    all_mods: set[str],
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
    worker_ids: list[str],
    speeds: list[float],
    max_waves: int,
    preserved_waves: list[list[dict]],
    rem_waves: list[tuple[list[set[str]], set[str]]],
    chosen_params: dict,
    rebalanced: bool,
    rem_worker_ids: list[str] | None = None,
    rem_speeds: list[float] | None = None,
    rem_wave_rosters: list[tuple[list[str], list[float]]] | None = None,
    silo_rejoin: dict[str, int] | None = None,
    silo_record: dict | None = None,
    silo_records: list[dict] | None = None,
) -> dict:
    """Assemble and verify a complete schema-v3 shard plan."""
    num_waves = len(preserved_waves) + len(rem_waves)
    owned: set[str] = set()
    all_shards: list[dict] = []
    waves_map: list[list[str]] = []
    wave_lint: dict[str, list[str]] = {}
    wave_summaries: list[dict] = []
    wave_records_by_idx: list[list[dict]] = []

    for wi, w_records in enumerate(preserved_waves):
        if w_records and "_nodes" in w_records[0]:
            owned = _assign_disjoint_owners(w_records, owned, cpu)
            w_comp = sum(s["est_cpu_s"] for s in w_records)
            w_uniq = math.fsum(cpu[m] for s in w_records for m in s["upload_modules"])
        else:
            for s in w_records:
                s["lint_modules"] = []
                s["lint_count"] = 0
                owned.update(s["upload_modules"])
            w_comp = sum(float(s["est_cpu_s"]) for s in w_records)
            w_uniq = math.fsum(cpu[m] for s in w_records for m in s["upload_modules"])
        w_walls = [float(s["est_wall_s"]) for s in w_records]
        wave_summaries.append({
            "wave": f"w{wi}",
            "shards": len(w_records),
            "modules": sum(s["upload_count"] for s in w_records),
            "min_wall_s": round(min(w_walls, default=0.0), 1),
            "max_wall_s": round(max(w_walls, default=0.0), 1),
            "dup": round(w_comp / max(w_uniq, 1e-6), 2),
        })
        waves_map.append([s["id"] for s in w_records])
        all_shards.extend(w_records)
        wave_records_by_idx.append(w_records)

    eff_rem_workers = rem_worker_ids if rem_worker_ids is not None else worker_ids
    eff_rem_speeds = rem_speeds if rem_speeds is not None else speeds

    start_idx = len(preserved_waves)
    for offset, (wnodes, wdone) in enumerate(rem_waves):
        wi = start_idx + offset
        if rem_wave_rosters is not None and offset < len(rem_wave_rosters):
            w_workers, w_speeds = rem_wave_rosters[offset]
        else:
            w_workers, w_speeds = eff_rem_workers, eff_rem_speeds
        w_records = _make_wave_records(
            wi, w_workers, wnodes, w_speeds, deps, rdeps, cpu
        )
        owned = _assign_disjoint_owners(w_records, owned, cpu)
        w_walls = [s["est_wall_s"] for s in w_records]
        w_comp = sum(s["est_cpu_s"] for s in w_records)
        w_uniq = math.fsum(cpu[m] for m in wdone)
        wave_summaries.append({
            "wave": f"w{wi}",
            "shards": len(w_records),
            "modules": len(wdone),
            "min_wall_s": round(min(w_walls, default=0.0), 1),
            "max_wall_s": round(max(w_walls, default=0.0), 1),
            "dup": round(w_comp / max(w_uniq, 1e-6), 2),
        })
        waves_map.append([s["id"] for s in w_records])
        all_shards.extend(w_records)
        wave_records_by_idx.append(w_records)

    all_silo_recs: list[dict] = list(silo_records or [])
    if silo_record is not None and not all_silo_recs:
        all_silo_recs = [silo_record]
    silos_info: list[dict] = []
    silo_tbe: list[str] = []
    for srec in all_silo_recs:
        owned.update(srec["upload_modules"])
        all_shards.append(srec)
        silo_tbe.extend(
            m for m in srec["upload_modules"] if m.startswith("TopologyByExample.")
        )
        info_entry: dict = {
            "worker": srec["worker"],
            "shard_id": srec["id"],
            "modules": srec["upload_count"],
            "est_wall_s": srec["est_wall_s"],
            "vm_speed": srec["vm_speed"],
        }
        if silo_rejoin and srec["worker"] in silo_rejoin:
            info_entry["rejoin_wave"] = silo_rejoin[srec["worker"]]
        silos_info.append(info_entry)
    silo_info: dict | None = silos_info[0] if silos_info else None

    w0_recs = wave_records_by_idx[0] if wave_records_by_idx else []
    wave0_planned_cpu = {
        m: round(cpu[m], 2)
        for s in w0_recs
        for m in s["upload_modules"]
    }

    final_wave_tbe: list[str] = []
    for wi, w_records in enumerate(wave_records_by_idx):
        tbe_mods = sorted(
            m
            for s in w_records
            for m in s["upload_modules"]
            if m.startswith("TopologyByExample.")
        )
        if wi < num_waves - 1:
            wave_lint[f"w{wi}"] = tbe_mods
        else:
            wave_lint[f"w{wi}"] = []
            final_wave_tbe = tbe_mods

    merge_mods = sorted(all_mods - owned)
    merge_lint = sorted(
        set(final_wave_tbe)
        | set(silo_tbe)
        | {m for m in merge_mods if m.startswith("TopologyByExample.")}
    )
    m_tot, m_cp, m_wall = _sim_4cpu(set(merge_mods), deps, cpu)

    for s in all_shards:
        s.pop("_nodes", None)

    total_build_wall = sum(ws["max_wall_s"] for ws in wave_summaries)
    total_sync = max(0, num_waves - 1) * SYNC_OVERHEAD_S
    speeds_map = {worker_ids[i]: round(speeds[i], 4) for i in range(len(worker_ids))}

    plan = {
        "schema_version": 3,
        "rebalanced": rebalanced,
        "max_waves": max_waves,
        "total_modules": len(all_mods),
        "workers": worker_ids,
        "worker_speeds": speeds_map,
        "num_waves": num_waves,
        "silo": silo_info,
        "silos": silos_info,
        "chosen_params": chosen_params,
        "wave0_planned_cpu": wave0_planned_cpu,
        "summary": {
            "workers": len(worker_ids),
            "num_waves": num_waves,
            "waves_build_wall_s": round(total_build_wall, 1),
            "waves_sync_s": round(total_sync, 1),
            "silo_est_wall_s": max((si["est_wall_s"] for si in silos_info), default=0.0),
            "merge_count": len(merge_mods),
            "merge_est_wall_s": round(m_wall, 1),
            "per_wave": wave_summaries,
        },
        "waves": waves_map,
        "wave_lint": wave_lint,
        "shards": {s["id"]: s for s in all_shards},
        "merge": {
            "modules": merge_mods,
            "lint_modules": merge_lint,
            "est_cpu_s": round(m_tot, 1),
            "est_cp_s": round(m_cp, 1),
            "est_wall_s": round(m_wall, 1),
        },
    }

    verify_plan(plan, all_mods, deps)
    return plan


def compute_plan(
    lean_dir: Path,
    *,
    workers: int = 19,
    max_waves: int = 9,
    timings_path: Path | None = DEFAULT_TIMINGS_PATH,
    worker_speeds: list[float] | None = None,
) -> dict:
    """Compute a complete, verified persistent multi-wave shard plan."""
    timings = _load_timings(timings_path)
    mod_to_path, root_globs, all_mods, deps, rdeps, lines_map = _load_graph(lean_dir, timings)
    cpu = {m: _estimate_cpu(m, lines_map[m], timings) for m in all_mods}

    main_pool, base_merge_set = _compute_merge_set(all_mods, rdeps)
    silo_groups, eff_merge_set = _compute_silo_groups(
        main_pool, base_merge_set, deps, rdeps, cpu, workers
    )
    pool0 = main_pool - (eff_merge_set - base_merge_set)

    order = _topo_order(pool0, deps)
    rcp0: dict[str, float] = {}
    for u in reversed(order):
        rcp0[u] = cpu[u] + max((rcp0[w] for w in rdeps[u] if w in pool0), default=0.0)
    fcp: dict[str, float] = {}
    for u in order:
        fcp[u] = cpu[u] + max((fcp[v] for v in deps[u] if v in pool0), default=0.0)
    max_cp = max(fcp.values(), default=0.0)

    worker_ids = [f"{i:02d}" for i in range(workers)]
    uniform_speeds = [1.0] * workers
    live_speeds = list(worker_speeds) if worker_speeds is not None else list(uniform_speeds)

    if len(pool0) <= 30 or max_cp <= 20.0 or max_waves <= 1:
        w0_nodes, w0_done = _pack_wave_cp_first(
            main_pool, set(), uniform_speeds, deps, rdeps, cpu, {
                u: cpu[u] for u in main_pool
            }, budget=1e9, max_dup=0.0
        )
        rem_small = main_pool - w0_done
        if rem_small:
            w0_nodes[0] |= _closure(rem_small, deps, main_pool)
        w0_records = _make_wave_records(
            0, worker_ids, w0_nodes, uniform_speeds, deps, rdeps, cpu
        )
        return _assemble_plan(
            all_mods=all_mods,
            deps=deps,
            rdeps=rdeps,
            cpu=cpu,
            worker_ids=worker_ids,
            speeds=live_speeds,
            max_waves=max_waves,
            preserved_waves=[w0_records],
            rem_waves=[],
            chosen_params={"mode": "small", "num_waves": 1},
            rebalanced=worker_speeds is not None,
        )

    # Big Wave 0 on all N workers (including bottom of silo_mods) overlaps deps download
    # variance with real work and yields full 4-core speed samples right away.
    w0_nodes, w0_done = _pack_wave_cp_first(
        pool0,
        set(),
        uniform_speeds,
        deps,
        rdeps,
        cpu,
        rcp0,
        budget=WAVE0_BUDGET_S,
        max_dup=WAVE0_MAX_DUP_S,
    )
    w0_records = _make_wave_records(
        0, worker_ids, w0_nodes, uniform_speeds, deps, rdeps, cpu
    )

    silo_rems = [g - w0_done for g in silo_groups if g - w0_done]
    silo_union = set().union(*silo_rems) if silo_rems else set()
    rem0 = pool0 - w0_done - silo_union
    ord_r = _topo_order(rem0, deps)
    rcp: dict[str, float] = {}
    for u in reversed(ord_r):
        rcp[u] = cpu[u] + max((rcp[w] for w in rdeps[u] if w in rem0), default=0.0)
    rcp = _apply_early_check_boost(rcp, rem0, deps, lean_dir)

    silo_records: list[dict] = []
    rem_worker_ids = list(worker_ids)
    rem_speeds = list(live_speeds)
    if silo_rems:
        speed_by_w = {worker_ids[i]: live_speeds[i] for i in range(workers)}
        rem_wave_cpu = math.fsum(cpu[m] for m in rem0)
        assigned = _assign_silo_workers(
            worker_ids, speed_by_w, silo_rems, rem_wave_cpu, deps, cpu, w0_done
        )
        silo_worker_set: set[str] = set()
        for silo_w, s_mods in assigned:
            silo_records.append(
                _make_silo_record(silo_w, s_mods, speed_by_w[silo_w], deps, rdeps, cpu, w0_done)
            )
            silo_worker_set.add(silo_w)
        rem_worker_ids = [w for w in worker_ids if w not in silo_worker_set]
        rem_speeds = [speed_by_w[w] for w in rem_worker_ids]

    rem_waves, _, chosen_params = _plan_remaining_waves(
        rem0,
        w0_done,
        eff_merge_set,
        rem_worker_ids,
        rem_speeds,
        deps,
        rdeps,
        cpu,
        rcp,
        start_wave=1,
        max_waves=max_waves,
    )
    chosen_params["max_cp_s"] = round(max_cp, 1)
    if silo_records:
        chosen_params["silo_worker"] = silo_records[0]["worker"]
        chosen_params["silo_workers"] = [sr["worker"] for sr in silo_records]

    return _assemble_plan(
        all_mods=all_mods,
        deps=deps,
        rdeps=rdeps,
        cpu=cpu,
        worker_ids=worker_ids,
        speeds=live_speeds,
        max_waves=max_waves,
        preserved_waves=[w0_records],
        rem_waves=rem_waves,
        chosen_params=chosen_params,
        rebalanced=worker_speeds is not None,
        rem_worker_ids=rem_worker_ids,
        rem_speeds=rem_speeds,
        silo_records=silo_records,
    )


def record_speed(
    plan_path: Path,
    shard_id: str,
    log_path: Path,
    build_dir: Path,
    *,
    wave_idx: int | None = None,
    wall_s: float | None = None,
    timings_path: Path | None = DEFAULT_TIMINGS_PATH,
) -> dict:
    """Measure live VM speed ratio from a wave's ``lake build`` log and save JSON.

    Wave 0 applies Bayesian shrinkage (prior weight 8 toward 1.0) so low-concurrency
    turbo-boost outliers do not over-assign Wave 1. Waves 1+ run under full 4-core load
    and accumulate full-load per-module ratios into wave-numbered ``w{wi}-{W}.json``
    files so ``tar --skip-old-files`` never drops updated speed estimates.
    """
    plan = json.loads(plan_path.read_text(encoding="utf-8"))
    shard = plan["shards"][shard_id]
    worker_id = str(shard["worker"])
    wi = int(wave_idx) if wave_idx is not None else int(shard.get("wave_index", 0))

    planned_cpu: dict[str, float] = _load_timings(timings_path)
    for k, v in plan.get("wave0_planned_cpu", {}).items():
        planned_cpu.setdefault(str(k), float(v))

    min_planned = 1.5 if wi == 0 else 2.0
    cur_ratios: list[float] = []
    if log_path.is_file():
        text = log_path.read_text(encoding="utf-8", errors="ignore")
        for mod, val_s, unit in BUILT_TIME_RE.findall(text):
            planned = planned_cpu.get(mod)
            if planned is None or planned < min_planned:
                continue
            actual = float(val_s) / 1000.0 if unit == "ms" else float(val_s)
            if actual > 0.05:
                cur_ratios.append(round(actual / planned, 4))

    # For Wave 2+, accumulate full-load samples from prior full-load wave (wi - 1 >= 1).
    prev_ratios: list[float] = []
    if wi >= 2:
        prev_file = build_dir / "_ci_speeds" / f"w{wi - 1}-{worker_id}.json"
        if prev_file.is_file():
            try:
                prev_data = json.loads(prev_file.read_text(encoding="utf-8"))
                prev_ratios = [float(x) for x in prev_data.get("ratios", [])]
            except Exception:
                prev_ratios = []

    all_ratios = prev_ratios + cur_ratios
    n = len(all_ratios)
    if n >= 3:
        raw_ratio = statistics.median(all_ratios)
        if wi == 0:
            # Big Wave 0 runs under 4-core load (~10-25 samples); light shrinkage avoids bias
            # while keeping Wave 1 tightly balanced.
            shrunk = (n * raw_ratio + 1.5 * 1.0) / (n + 1.5)
            method = "w0_shrunk_median"
        elif n < 10:
            shrunk = (n * raw_ratio + 2.0 * 1.0) / (n + 2.0)
            method = "full_load_shrunk_median"
        else:
            shrunk = raw_ratio
            method = "full_load_median"
    elif wall_s is not None and wall_s > 0.5 and float(shard.get("est_wall_s", 0.0)) > 0.5:
        raw_ratio = wall_s / float(shard["est_wall_s"])
        shrunk = (raw_ratio + 1.0) / 2.0 if wi == 0 else raw_ratio
        method = "wall_ratio"
    else:
        raw_ratio = 1.0
        shrunk = 1.0
        method = "default"

    clamped = round(min(MAX_SPEED_RATIO, max(MIN_SPEED_RATIO, shrunk)), 4)
    rec = {
        "worker": worker_id,
        "wave_index": wi,
        "shard": shard_id,
        "speed_ratio": clamped,
        "raw_ratio": round(raw_ratio, 4),
        "samples": n,
        "wave_samples": len(cur_ratios),
        "method": method,
        "wall_s": round(wall_s, 2) if wall_s is not None else None,
        "ratios": all_ratios[-200:],
    }
    out_file = build_dir / "_ci_speeds" / f"w{wi}-{worker_id}.json"
    out_file.parent.mkdir(parents=True, exist_ok=True)
    out_file.write_text(json.dumps(rec, indent=2) + "\n", encoding="utf-8")
    return rec


def _load_worker_speeds(
    build_dir: Path, worker_ids: list[str], after_wave: int
) -> tuple[list[float], int]:
    """Load the latest measured speed ratio (wave ``<= after_wave``) for each worker."""
    speeds_dir = build_dir / "_ci_speeds"
    speeds: list[float] = []
    measured_count = 0
    for wid in worker_ids:
        ratio = 1.0
        found = False
        for k in range(after_wave, -1, -1):
            sf = speeds_dir / f"w{k}-{wid}.json"
            if sf.is_file():
                try:
                    data = json.loads(sf.read_text(encoding="utf-8"))
                    ratio = float(data.get("speed_ratio", 1.0))
                    found = True
                    break
                except Exception:
                    pass
        if not found:
            sf_legacy = speeds_dir / f"worker-{wid}.json"
            if sf_legacy.is_file():
                try:
                    data = json.loads(sf_legacy.read_text(encoding="utf-8"))
                    ratio = float(data.get("speed_ratio", 1.0))
                    found = True
                except Exception:
                    pass
        if found:
            measured_count += 1
        ratio = min(MAX_SPEED_RATIO, max(MIN_SPEED_RATIO, ratio))
        speeds.append(round(ratio, 4))
    return speeds, measured_count


def rebalance_plan(
    plan_path: Path,
    lean_dir: Path,
    build_dir: Path,
    out_path: Path,
    *,
    after_wave: int = 0,
    timings_path: Path | None = DEFAULT_TIMINGS_PATH,
    _graph: tuple | None = None,
) -> dict:
    """Deterministically re-pack Waves ``after_wave + 1 .. W-1`` using live VM speeds."""
    old_plan = json.loads(plan_path.read_text(encoding="utf-8"))
    worker_ids: list[str] = list(old_plan["workers"])
    max_waves = int(old_plan.get("max_waves", 9))

    if after_wave >= int(old_plan["num_waves"]):
        return old_plan

    speeds, measured_count = _load_worker_speeds(build_dir, worker_ids, after_wave)

    timings = _load_timings(timings_path)
    mod_to_path, root_globs, all_mods, deps, rdeps, lines_map = (
        _graph if _graph is not None else _load_graph(lean_dir, timings)
    )
    cpu = {m: _estimate_cpu(m, lines_map[m], timings) for m in all_mods}
    main_pool, base_merge_set = _compute_merge_set(all_mods, rdeps)
    old_params = old_plan.get("chosen_params") or {}
    silo_expanded = bool(old_params.get("silo_expanded", False)) if after_wave >= 1 else False

    preserved_waves: list[list[dict]] = []
    already_owned: set[str] = set()
    w0_owned: set[str] = set()
    for wi in range(after_wave + 1):
        recs = [dict(old_plan["shards"][sid]) for sid in old_plan["waves"][wi]]
        preserved_waves.append(recs)
        for s in recs:
            already_owned.update(s["upload_modules"])
            if wi == 0:
                w0_owned.update(s["upload_modules"])

    speed_by_w = {worker_ids[i]: speeds[i] for i in range(len(worker_ids))}

    silo_groups, eff_merge_set = _compute_silo_groups(
        main_pool, base_merge_set, deps, rdeps, cpu, len(worker_ids)
    )
    pool0 = main_pool - (eff_merge_set - base_merge_set)

    silo_rems = [g - w0_owned for g in silo_groups if g - w0_owned]
    silo_union = set().union(*silo_rems) if silo_rems else set()
    rem = pool0 - already_owned - silo_union
    order = _topo_order(rem, deps)
    rcp: dict[str, float] = {}
    for u in reversed(order):
        rcp[u] = cpu[u] + max((rcp[w] for w in rdeps[u] if w in rem), default=0.0)
    rcp = _apply_early_check_boost(rcp, rem, deps, lean_dir)

    silo_records: list[dict] = []
    rem_worker_ids = list(worker_ids)
    rem_speeds = list(speeds)
    if silo_rems:
        old_silos = _plan_silos(old_plan)
        if after_wave >= 1 and len(old_silos) == len(silo_rems) and all(
            str(os_i.get("worker", "")) in speed_by_w for os_i in old_silos
        ):
            assigned = [
                (str(old_silos[idx]["worker"]), silo_rems[idx])
                for idx in range(len(silo_rems))
            ]
        else:
            assigned = _assign_silo_workers(
                worker_ids, speed_by_w, silo_rems, math.fsum(cpu[m] for m in rem), deps, cpu,
                w0_owned,
            )
        silo_worker_set: set[str] = set()
        for silo_w, s_mods in assigned:
            silo_records.append(
                _make_silo_record(silo_w, s_mods, speed_by_w[silo_w], deps, rdeps, cpu, w0_owned)
            )
            silo_worker_set.add(silo_w)
        rem_worker_ids = [w for w in worker_ids if w not in silo_worker_set]
        rem_speeds = [speed_by_w[w] for w in rem_worker_ids]

    silo_rejoin_candidates: list[tuple[str, float, float]] | None = None
    elapsed_before_start = 0.0
    if after_wave in (0, 1, 2) and silo_records:
        elapsed_before_start = (
            sum(
                max((float(s["est_wall_s"]) for s in preserved_waves[wi]), default=0.0)
                for wi in range(1, after_wave + 1)
            )
            + after_wave * SYNC_OVERHEAD_S
        )
        # Only silo 0 (HSFormal on a fast ~0.85x VM) finishes well ahead of Wave 5 and catches up
        # cleanly before Wave 6; silo 1 (Vaught on the slowest ~1.35x VM) finishes right at Wave 5's
        # end and would stall Wave 6 by ~15-20s catching up. Passing the candidate on after_wave=0/1/2
        # keeps budget_s consistent across rebalances without oscillating between 7 and 8 waves.
        srec0 = silo_records[0]
        silo_rejoin_candidates = [
            (str(srec0["worker"]), float(srec0["vm_speed"]), float(srec0["est_wall_s"]) * 0.90)
        ]

    rem_waves, _, chosen_params = _plan_remaining_waves(
        rem,
        already_owned,
        eff_merge_set,
        rem_worker_ids,
        rem_speeds,
        deps,
        rdeps,
        cpu,
        rcp,
        start_wave=after_wave + 1,
        max_waves=max_waves,
        silo_rejoin_candidates=silo_rejoin_candidates,
        elapsed_before_start=elapsed_before_start,
    )
    rem_wave_rosters = chosen_params.pop("_wave_rosters", None)
    silo_rejoin = chosen_params.get("silo_rejoin")
    chosen_params["after_wave"] = after_wave
    chosen_params["measured_workers"] = measured_count
    chosen_params["speed_min"] = round(min(speeds), 3)
    chosen_params["speed_max"] = round(max(speeds), 3)
    if silo_records:
        chosen_params["silo_worker"] = silo_records[0]["worker"]
        chosen_params["silo_workers"] = [sr["worker"] for sr in silo_records]

    new_plan = _assemble_plan(
        all_mods=all_mods,
        deps=deps,
        rdeps=rdeps,
        cpu=cpu,
        worker_ids=worker_ids,
        speeds=speeds,
        max_waves=max_waves,
        preserved_waves=preserved_waves,
        rem_waves=rem_waves,
        chosen_params=chosen_params,
        rebalanced=True,
        rem_worker_ids=rem_worker_ids,
        rem_speeds=rem_speeds,
        rem_wave_rosters=rem_wave_rosters,
        silo_rejoin=silo_rejoin,
        silo_records=silo_records,
    )

    out_path.parent.mkdir(parents=True, exist_ok=True)
    tmp_out = out_path.with_suffix(".json.tmp")
    tmp_out.write_text(json.dumps(new_plan, indent=2) + "\n", encoding="utf-8")
    os.replace(tmp_out, out_path)
    return new_plan


def verify_plan(
    plan: dict, all_mods: set[str], deps: dict[str, set[str]]
) -> None:
    """Assert partition completeness, disjointness, lint coverage, and wave closure."""
    seen: dict[str, str] = {}
    num_waves = int(plan["num_waves"])
    wave_mods: list[set[str]] = [set() for _ in range(num_waves)]

    for wi, shard_ids in enumerate(plan["waves"]):
        for sid in shard_ids:
            s = plan["shards"][sid]
            if s["wave_index"] != wi:
                raise AssertionError(
                    f"Shard {sid} wave_index mismatch ({s['wave_index']} != {wi})"
                )
            for m in s["upload_modules"]:
                if m in seen:
                    raise AssertionError(f"Module {m} owned by both {seen[m]} and {sid}")
                seen[m] = sid
                wave_mods[wi].add(m)

    w0_set = wave_mods[0] if wave_mods else set()
    for silo_info in _plan_silos(plan):
        sid = str(silo_info["shard_id"])
        s = plan["shards"][sid]
        this_silo: set[str] = set()
        for m in s["upload_modules"]:
            if m in seen:
                raise AssertionError(f"Module {m} owned by both {seen[m]} and {sid}")
            seen[m] = sid
            this_silo.add(m)
        shared = set(s.get("shared_inputs", ()))
        if shared:
            if (not all(m.startswith("TauCeti.") for m in shared)
                    or not shared.issubset(set().union(*wave_mods))
                    or shared != _closure(this_silo, deps) - this_silo - w0_set):
                raise AssertionError(f"Invalid shared inputs for {sid}: {sorted(shared)[:5]}")
        silo_allowed = this_silo | w0_set | shared
        for m in this_silo | shared:
            if not deps[m].issubset(silo_allowed):
                bad = deps[m] - silo_allowed
                raise AssertionError(
                    f"Silo module {m} depends outside {sid}+w0: {sorted(bad)[:5]}"
                )

    for m in plan["merge"]["modules"]:
        if m in seen:
            raise AssertionError(f"Module {m} owned by both {seen[m]} and merge")
        seen[m] = "merge"

    missing = all_mods - set(seen)
    extra = set(seen) - all_mods
    if missing or extra:
        raise AssertionError(
            f"Partition mismatch: {len(missing)} missing, {len(extra)} extra"
        )

    cum: set[str] = set()
    for wi in range(num_waves):
        cum |= wave_mods[wi]
        for m in wave_mods[wi]:
            if not deps[m].issubset(cum):
                bad = deps[m] - cum
                raise AssertionError(
                    f"Wave {wi} module {m} depends outside waves 0..{wi}: {sorted(bad)[:5]}"
                )

    lint_seen: dict[str, str] = {}
    for wname, mods in plan["wave_lint"].items():
        for m in mods:
            if m in lint_seen:
                raise AssertionError(f"Module {m} linted by both {lint_seen[m]} and {wname}")
            lint_seen[m] = f"wave_lint:{wname}"
    for sid, s in plan["shards"].items():
        for m in s["lint_modules"]:
            if m in lint_seen:
                raise AssertionError(f"Module {m} linted by both {lint_seen[m]} and {sid}")
            lint_seen[m] = sid
    for m in plan["merge"]["lint_modules"]:
        if m in lint_seen:
            raise AssertionError(f"Module {m} linted by both {lint_seen[m]} and merge")
        lint_seen[m] = "merge"

    expected_lint = {m for m in all_mods if m.startswith("TopologyByExample.")}
    if set(lint_seen) != expected_lint:
        raise AssertionError(
            f"Lint coverage mismatch: {len(expected_lint - set(lint_seen))} missing, "
            f"{len(set(lint_seen) - expected_lint)} extra"
        )


def _module_build_files(build_dir: Path, mod: str) -> list[str]:
    """Return paths relative to ``build_dir`` for all Lake outputs of ``mod``."""
    parts = mod.split(".")
    stem = parts[-1]
    rel_parent = Path(*parts[:-1]) if len(parts) > 1 else Path(".")
    files: list[str] = []

    lib_parent = build_dir / "lib" / "lean" / rel_parent
    if lib_parent.is_dir():
        prefix = stem + "."
        for entry in sorted(lib_parent.iterdir()):
            if entry.is_file() and entry.name.startswith(prefix):
                files.append(entry.relative_to(build_dir).as_posix())

    ir_parent = build_dir / "ir" / rel_parent
    if ir_parent.is_dir():
        for suffix in (".c", ".c.hash"):
            cand = ir_parent / (stem + suffix)
            if cand.is_file():
                files.append(cand.relative_to(build_dir).as_posix())

    return files


def pack_shard(plan_path: Path, shard_id: str, build_dir: Path, out_path: Path) -> int:
    """Create a ``.tar.zst`` archive of ``shard_id``'s owned outputs (+ wave speed JSON)."""
    plan = json.loads(plan_path.read_text(encoding="utf-8"))
    shard = plan["shards"][shard_id]
    rel_files: list[str] = []
    missing_mods: list[str] = []
    for mod in shard["upload_modules"]:
        mfiles = _module_build_files(build_dir, mod)
        if not mfiles:
            missing_mods.append(mod)
        rel_files.extend(mfiles)

    if missing_mods:
        raise RuntimeError(
            f"Shard {shard_id} missing build outputs for {len(missing_mods)} module(s), "
            f"e.g. {missing_mods[:5]}"
        )

    # Include this worker's wave-numbered speed JSON if recorded for this wave.
    wi = int(shard.get("wave_index", -1))
    worker_id = str(shard["worker"])
    speed_rel = f"_ci_speeds/w{wi}-{worker_id}.json"
    if (build_dir / speed_rel).is_file():
        rel_files.append(speed_rel)

    out_path.parent.mkdir(parents=True, exist_ok=True)
    file_list = "\0".join(rel_files).encode("utf-8")

    tar_proc = subprocess.Popen(
        ["tar", "-C", str(build_dir), "--null", "-T", "-", "-cf", "-"],
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
    )
    with out_path.open("wb") as out_f:
        zstd_proc = subprocess.Popen(
            ["zstd", "-T0", "-1", "-q", "-c"],
            stdin=tar_proc.stdout,
            stdout=out_f,
        )
        assert tar_proc.stdout is not None
        tar_proc.stdout.close()
        assert tar_proc.stdin is not None
        tar_proc.stdin.write(file_list)
        tar_proc.stdin.close()
        zrc = zstd_proc.wait()
        trc = tar_proc.wait()

    if trc != 0 or zrc != 0:
        raise RuntimeError(f"pack failed (tar={trc}, zstd={zrc})")
    return len(rel_files)


# ---------------------------------------------------------------------------
# GitHub Actions REST API artifact sync for persistent workers & Merge stream
# ---------------------------------------------------------------------------


class _NoAuthCrossHostRedirect(urllib.request.HTTPRedirectHandler):
    """Strip Authorization when GitHub redirects artifact downloads to Azure Blob."""

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        new_req = super().redirect_request(req, fp, code, msg, headers, newurl)
        if new_req is None:
            return None
        old_host = urllib.parse.urlparse(req.full_url).netloc
        new_host = urllib.parse.urlparse(new_req.full_url).netloc
        if old_host != new_host:
            new_req.remove_header("Authorization")
        return new_req


_HTTP_OPENER = urllib.request.build_opener(_NoAuthCrossHostRedirect())


def _api_headers(token: str) -> dict[str, str]:
    return {
        "Authorization": f"Bearer {token}",
        "Accept": "application/vnd.github+json",
        "X-GitHub-Api-Version": "2022-11-28",
        "User-Agent": "topology-by-example-lean-ci",
    }


def _github_api_json(
    url: str,
    token: str,
    retries: int = 5,
    etag_cache: dict[str, tuple[str, dict]] | None = None,
    quota_wait_s: float = 1200.0,
    network_wait_s: float = 300.0,
) -> tuple[dict, int | None]:
    """GET JSON from GitHub REST API with ETag (304 = 0 quota) and rate-limit backoff.

    All runs of the repository share one hourly quota. Once it is spent, wait for
    it to reset, for up to ``quota_wait_s``, without using up the retries. Connection
    failures and timeouts are retried for up to ``network_wait_s`` in the same way, since
    one worker giving up fails the whole build.
    """
    last_err: Exception | None = None
    attempt = 0
    quota_deadline = time.monotonic() + quota_wait_s
    network_deadline = time.monotonic() + network_wait_s
    while attempt < retries:
        headers = _api_headers(token)
        if etag_cache is not None and url in etag_cache:
            headers["If-None-Match"] = etag_cache[url][0]
        req = urllib.request.Request(url, headers=headers)
        try:
            with _HTTP_OPENER.open(req, timeout=30) as resp:
                data = json.loads(resp.read().decode("utf-8"))
                etag = resp.headers.get("ETag")
                if etag_cache is not None and etag:
                    etag_cache[url] = (etag, data)
                return data, _remaining_requests(resp.headers)
        except urllib.error.HTTPError as exc:
            if exc.code == 304 and etag_cache is not None and url in etag_cache:
                return etag_cache[url][1], _remaining_requests(exc.headers)
            last_err = exc
            quota_spent = (
                exc.code in (403, 429)
                and _remaining_requests(exc.headers) == 0
                and time.monotonic() < quota_deadline
            )
            if exc.code in (403, 429) and (quota_spent or attempt + 1 < retries):
                wait_s = min(60.0, 5.0 * (2**attempt))
                retry_after = exc.headers.get("Retry-After") if exc.headers else None
                reset_hdr = exc.headers.get("X-RateLimit-Reset") if exc.headers else None
                if retry_after and retry_after.isdigit():
                    wait_s = min(60.0, max(1.0, float(retry_after)))
                elif reset_hdr and reset_hdr.isdigit():
                    delta = float(int(reset_hdr)) - time.time() + 1.0
                    if delta > 0:
                        wait_s = min(60.0, delta)
                wait_s += random.uniform(0.5, 2.5)
                print(
                    f"::warning::GitHub API HTTP {exc.code} for {url}; backing off {wait_s:.1f}s",
                    flush=True,
                )
                time.sleep(wait_s)
                if not quota_spent:
                    attempt += 1
                continue
            if attempt + 1 < retries:
                time.sleep(min(10.0, 0.75 * (2**attempt)))
        except Exception as exc:
            last_err = exc
            if isinstance(exc, OSError) and time.monotonic() < network_deadline:
                print(f"::warning::GitHub API request failed for {url}: {exc}; retrying", flush=True)
                time.sleep(random.uniform(2.0, 5.0))
                continue
            if attempt + 1 < retries:
                time.sleep(min(10.0, 0.75 * (2**attempt)))
        attempt += 1
    raise RuntimeError(f"GitHub API GET failed for {url}: {last_err}")


def _remaining_requests(headers) -> int | None:
    value = headers.get("X-RateLimit-Remaining") if headers else None
    return int(value) if value and value.isdigit() else None


class _ArtifactPoll:
    """Back off together when the shared Actions quota is low or a wave stalls."""

    def __init__(self, interval: float):
        self.interval = interval
        self.count = -1
        self.delay = interval
        self.remaining: int | None = None

    def next_delay(
        self, count: int, remaining: int | None, missing: int = 0
    ) -> float:
        # All workers watch the same uploads. A queued sibling can leave them
        # waiting for minutes. Resume short polls when uploads progress and few
        # are missing. One build at short polls spends most of the hourly quota.
        many = missing > 3
        if count > self.count:
            self.delay = max(self.interval, 8.0) if many else self.interval
        else:
            self.delay = min(
                max(self.interval, 60.0 if many else 12.0), 2 * self.delay
            )
        self.count = count
        # A 304 without rate headers does not mean the quota has recovered.
        if remaining is not None:
            self.remaining = remaining
        delay = self.delay
        if self.remaining is not None and self.remaining < 100:
            delay = max(delay, 40.0)
        elif self.remaining is not None and self.remaining < 300:
            delay = max(delay, 20.0)
        return delay + random.uniform(0.0, 0.5)


def _list_run_artifacts(
    repo: str,
    run_id: str,
    token: str,
    etag_cache: dict[str, tuple[str, dict]] | None = None,
    *,
    expected: Collection[str] | None = None,
) -> tuple[dict[str, int], int | None]:
    """List unexpired artifacts of this plan, keyed by their unprefixed names."""
    # A full rerun shares the run ID with earlier attempts. The assignment of
    # modules to workers can change after calibration even at the same commit.
    prefix = os.environ.get("LEAN_ARTIFACT_PREFIX", "")
    out: dict[str, int] = {}
    min_rem: int | None = None
    page = 1
    while True:
        url = (
            f"https://api.github.com/repos/{repo}/actions/runs/{run_id}"
            f"/artifacts?per_page=100&page={page}"
        )
        data, rem = _github_api_json(url, token, etag_cache=etag_cache)
        if rem is not None:
            min_rem = rem if min_rem is None else min(min_rem, rem)
        arts = data.get("artifacts", [])
        for a in arts:
            name = str(a["name"])
            if name.startswith(prefix) and not a.get("expired", False):
                out[name.removeprefix(prefix)] = int(a["id"])
        # A rerun can have many pages belonging to earlier attempts.
        if expected and all(name in out for name in expected):
            break
        total_count = int(data.get("total_count", len(arts)))
        if len(arts) < 100 or page * 100 >= total_count:
            break
        page += 1
    return out, min_rem


def _check_worker_failures(
    repo: str,
    run_id: str,
    token: str,
    etag_cache: dict[str, tuple[str, dict]] | None = None,
) -> None:
    """Abort fast if any persistent Lean worker job has failed/cancelled."""
    page = 1
    failed: list[str] = []
    while True:
        url = (
            f"https://api.github.com/repos/{repo}/actions/runs/{run_id}"
            f"/jobs?per_page=100&page={page}"
        )
        data, _ = _github_api_json(url, token, etag_cache=etag_cache)
        jobs = data.get("jobs", [])
        for j in jobs:
            name = str(j.get("name", ""))
            concl = j.get("conclusion")
            if name.startswith("Lean worker ") and concl in (
                "failure",
                "cancelled",
                "timed_out",
            ):
                failed.append(f"{name} ({concl})")
        if len(jobs) < 100:
            break
        page += 1
    if failed:
        raise RuntimeError(f"Sibling worker job(s) failed: {', '.join(failed)}")


# Jobs of this account that GitHub runs at once, as observed, and the jobs a cold build needs together.
RUNNER_LIMIT = 40
COLD_BUILD_JOBS = 19


def _run_order(run: dict) -> tuple[int, int]:
    """Pushes to main go first, then the order in which the runs were created."""
    main = run.get("event") == "push" and run.get("head_branch") == "main"
    return (0 if main else 1, int(run["id"]))


def _runner_demand(jobs: list[dict]) -> tuple[bool, int]:
    """Whether a run has passed its plan, and how many runners it still needs."""
    plan = next((j for j in jobs if j.get("name") == "Lean plan"), None)
    if plan is None or plan.get("status") != "completed":
        return False, COLD_BUILD_JOBS
    if plan.get("conclusion") == "success" and not any(
        str(j.get("name", "")).startswith("Lean worker") for j in jobs
    ):
        # GitHub has not yet created the jobs that follow the plan.
        return True, COLD_BUILD_JOBS
    return True, sum(j.get("status") != "completed" for j in jobs)


def may_start_build(
    run_id: int,
    runs: list[dict],
    jobs_of: Callable[[int], list[dict]],
    limit: int = RUNNER_LIMIT,
) -> bool:
    """Whether the runners can hold this cold build beside those with an earlier turn.

    ``runs`` are the unfinished runs of the workflow. ``jobs_of`` costs a request,
    so it is asked only until the answer is known.
    """
    me = next((r for r in runs if int(r["id"]) == run_id), None)
    if me is None:
        return True
    others = sorted((r for r in runs if int(r["id"]) != run_id), key=_run_order)
    # Every other run may hold a runner for its plan or its Python tests.
    room = limit - COLD_BUILD_JOBS - len(others)
    needed = 0
    for run in others:
        ahead = _run_order(run) < _run_order(me)
        if not ahead and _run_order(me)[0] != 0:
            break
        started, demand = _runner_demand(jobs_of(int(run["id"])))
        if not ahead and not started:
            continue  # it will wait for this build of main
        needed += demand
        if needed > max(room, 0):
            return False
    return True


def wait_turn(*, timeout_s: float = 18000.0, poll_s: float = 60.0) -> float:
    """Hold a cold build back until there are runners for all its workers.

    A worker keeps its runner while it waits for its siblings, so several cold
    builds that each have a few runners block one another until they time out.
    Never fails: on an error or after ``timeout_s`` the build goes ahead.
    """
    repo = os.environ["GITHUB_REPOSITORY"]
    run_id = int(os.environ["GITHUB_RUN_ID"])
    token = os.environ["GH_TOKEN"]
    api = f"https://api.github.com/repos/{repo}/actions"
    etag_cache: dict[str, tuple[str, dict]] = {}

    def jobs_of(other: int) -> list[dict]:
        data, _ = _github_api_json(
            f"{api}/runs/{other}/jobs?per_page=100", token, etag_cache=etag_cache
        )
        return data.get("jobs", [])

    t0 = time.monotonic()
    while True:
        try:
            data, remaining = _github_api_json(
                f"{api}/workflows/checks.yml/runs?per_page=100", token, etag_cache=etag_cache
            )
            runs = [r for r in data.get("workflow_runs", []) if r.get("status") != "completed"]
            ready = may_start_build(run_id, runs, jobs_of)
        except Exception as exc:  # noqa: BLE001
            print(f"Could not read the build queue ({exc}); going ahead.", flush=True)
            break
        waited = time.monotonic() - t0
        if ready or waited >= timeout_s:
            break
        me = next(r for r in runs if int(r["id"]) == run_id)
        ahead = sum(_run_order(r) < _run_order(me) for r in runs)
        print(f"Waiting for runners after {waited:.0f}s; {ahead} earlier runs.", flush=True)
        # All waiting builds share one hourly quota, and those far back have longest to wait.
        delay = poll_s * min(1 + ahead, 5)
        if remaining is not None and remaining < 300:
            delay = max(delay, 300.0)
        time.sleep(delay + random.uniform(0.0, 5.0))
    waited = time.monotonic() - t0
    print(f"Starting the build after waiting {waited:.0f}s.", flush=True)
    return waited


def _expected_artifacts(
    plan: dict, *, wave_idx: int | None = None, silo: bool = False
) -> dict[str, str]:
    """Return ``{artifact_name: shard_id}`` expected for a wave or silo."""
    if silo:
        return {
            f"lean-out-{si['shard_id']}": str(si["shard_id"])
            for si in _plan_silos(plan)
        }
    assert wave_idx is not None
    if wave_idx < 0 or wave_idx >= len(plan["waves"]):
        return {}
    return {f"lean-out-{sid}": sid for sid in plan["waves"][wave_idx]}


def wait_wave(
    plan_path: Path,
    *,
    wave_idx: int | None = None,
    silo: bool = False,
    timeout_s: int = 1500,
    poll_s: float = 2.5,
    job_check_s: float = 60.0,
) -> float:
    """Wait (using ETag-cached polling) until all artifacts for wave/silo are uploaded."""
    plan = json.loads(plan_path.read_text(encoding="utf-8"))
    expected = _expected_artifacts(plan, wave_idx=wave_idx, silo=silo)
    if not expected:
        return 0.0

    label = "silo" if silo else f"wave {wave_idx}"
    repo = os.environ["GITHUB_REPOSITORY"]
    run_id = os.environ["GITHUB_RUN_ID"]
    token = os.environ["GH_TOKEN"]

    t0 = time.monotonic()
    deadline = t0 + timeout_s
    last_job_check = t0
    etag_cache: dict[str, tuple[str, dict]] = {}
    polls = 0
    poll = _ArtifactPoll(poll_s)

    while True:
        polls += 1
        arts, min_rem = _list_run_artifacts(
            repo, run_id, token, etag_cache=etag_cache, expected=expected
        )
        found = {name: arts[name] for name in expected if name in arts}
        if len(found) == len(expected):
            if polls > 1:
                # Brief settle pause so actions/download-artifact@v4's backend listing catches up.
                time.sleep(0.5)
            break
        now = time.monotonic()
        if now >= deadline:
            missing = sorted(set(expected) - set(found))
            raise TimeoutError(
                f"Timed out waiting for {label} artifacts: {missing[:5]}"
            )
        if now - last_job_check >= job_check_s:
            _check_worker_failures(repo, run_id, token, etag_cache=etag_cache)
            last_job_check = now
        time.sleep(min(deadline - now, poll.next_delay(
            len(found), min_rem, len(expected) - len(found))))

    wait_s = time.monotonic() - t0
    print(
        f"Ready {label}: {len(expected)}/{len(expected)} artifacts after "
        f"wait={wait_s:.1f}s ({polls} polls)",
        flush=True,
    )
    return wait_s


def _unpack_tar_zst_file(archive_path: Path, build_dir: Path) -> int:
    """Unpack one ``.tar.zst`` file into ``build_dir`` using streaming zstd|tar."""
    tar_flags = ["--skip-old-files"] if sys.platform != "darwin" else ["-k"]
    zstd_proc = subprocess.Popen(
        ["zstd", "-dc", "-q", str(archive_path)],
        stdout=subprocess.PIPE,
    )
    tar_proc = subprocess.Popen(
        ["tar", "-C", str(build_dir), *tar_flags, "-xf", "-"],
        stdin=zstd_proc.stdout,
    )
    assert zstd_proc.stdout is not None
    zstd_proc.stdout.close()
    trc = tar_proc.wait()
    zrc = zstd_proc.wait()
    if zrc != 0 or (trc != 0 and sys.platform != "darwin"):
        raise RuntimeError(
            f"Unpack failed for {archive_path} (zstd={zrc}, tar={trc})"
        )
    return archive_path.stat().st_size


def unpack_wave(
    plan_path: Path,
    archive_dir: Path,
    build_dir: Path,
    *,
    wave_idx: int | None = None,
    silo: bool = False,
    skip_shard: str | None = None,
    max_workers: int = 6,
    cleanup: bool = True,
) -> float:
    """Verify and unpack downloaded ``.tar.zst`` archives for a wave or silo."""
    plan = json.loads(plan_path.read_text(encoding="utf-8"))
    expected = _expected_artifacts(plan, wave_idx=wave_idx, silo=silo)
    if not expected:
        return 0.0

    label = "silo" if silo else f"wave {wave_idx}"
    build_dir.mkdir(parents=True, exist_ok=True)
    needed_sids = sorted(sid for sid in expected.values() if sid != skip_shard)
    if not needed_sids:
        if cleanup and archive_dir.is_dir():
            shutil.rmtree(archive_dir, ignore_errors=True)
        return 0.0

    found_files: dict[str, Path] = {}
    if archive_dir.is_dir():
        for p in sorted(archive_dir.rglob("*.tar.zst")):
            sid = p.name[: -len(".tar.zst")]
            found_files.setdefault(sid, p)

    missing = [sid for sid in needed_sids if sid not in found_files]
    fallback_bytes = 0
    if missing:
        token = os.environ.get("GH_TOKEN", "")
        repo = os.environ.get("GITHUB_REPOSITORY", "")
        run_id = os.environ.get("GITHUB_RUN_ID", "")
        if token and repo and run_id:
            print(
                f"::warning::actions/download-artifact@v4 missed {len(missing)} archive(s) for "
                f"{label} ({missing[:5]}); fetching missing via REST fallback...",
                flush=True,
            )
            arts: dict[str, int] = {}
            for attempt in range(3):
                arts, _ = _list_run_artifacts(repo, run_id, token)
                if all(f"lean-out-{sid}" in arts for sid in missing):
                    break
                time.sleep(1.5 * (attempt + 1))
            still_missing = [sid for sid in missing if f"lean-out-{sid}" not in arts]
            if still_missing:
                raise FileNotFoundError(
                    f"Missing {len(still_missing)} archive(s) for {label} even via REST: "
                    f"{still_missing[:5]}"
                )
            with ThreadPoolExecutor(max_workers=min(max_workers, len(missing))) as pool:
                futs = [
                    pool.submit(
                        _download_and_unpack_artifact,
                        repo,
                        arts[f"lean-out-{sid}"],
                        f"lean-out-{sid}",
                        token,
                        build_dir,
                    )
                    for sid in missing
                ]
                for fut in as_completed(futs):
                    fallback_bytes += fut.result()
            needed_sids = [sid for sid in needed_sids if sid in found_files]
        else:
            raise FileNotFoundError(
                f"Missing {len(missing)} downloaded archive(s) for {label} in {archive_dir}: "
                f"{missing[:5]}"
            )

    t0 = time.monotonic()
    total_bytes = fallback_bytes
    if needed_sids:
        with ThreadPoolExecutor(max_workers=max_workers) as pool:
            futs = [
                pool.submit(_unpack_tar_zst_file, found_files[sid], build_dir)
                for sid in needed_sids
            ]
            for fut in as_completed(futs):
                total_bytes += fut.result()

    if cleanup and archive_dir.is_dir():
        shutil.rmtree(archive_dir, ignore_errors=True)

    unpack_s = time.monotonic() - t0
    print(
        f"Unpacked {label}: {len(needed_sids) + len(missing)}/{len(expected)} archives "
        f"({total_bytes / (1024 * 1024):.1f} MiB, fallback={len(missing)}) in {unpack_s:.1f}s",
        flush=True,
    )
    return unpack_s


def _download_and_unpack_artifact(
    repo: str,
    artifact_id: int,
    artifact_name: str,
    token: str,
    build_dir: Path,
    retries: int = 4,
) -> int:
    """Download one GitHub artifact zip and extract its ``.tar.zst`` into ``build_dir``."""
    url = f"https://api.github.com/repos/{repo}/actions/artifacts/{artifact_id}/zip"
    zip_bytes: bytes | None = None
    last_err: Exception | None = None
    for attempt in range(retries):
        req = urllib.request.Request(url, headers=_api_headers(token))
        try:
            with _HTTP_OPENER.open(req, timeout=120) as resp:
                zip_bytes = resp.read()
            break
        except Exception as exc:
            last_err = exc
            if attempt + 1 < retries:
                time.sleep(min(8.0, 1.0 * (2**attempt)))
    if zip_bytes is None:
        raise RuntimeError(
            f"Failed downloading artifact {artifact_name} (id={artifact_id}): {last_err}"
        )

    tar_flags = ["--skip-old-files"] if sys.platform != "darwin" else ["-k"]
    with zipfile.ZipFile(io.BytesIO(zip_bytes)) as zf:
        entries = [n for n in zf.namelist() if n.endswith(".tar.zst")]
        if not entries:
            raise RuntimeError(f"Artifact {artifact_name} contains no .tar.zst archive")
        for entry in entries:
            raw_zst = zf.read(entry)
            zstd_proc = subprocess.Popen(
                ["zstd", "-dc", "-q"],
                stdin=subprocess.PIPE,
                stdout=subprocess.PIPE,
            )
            tar_proc = subprocess.Popen(
                ["tar", "-C", str(build_dir), *tar_flags, "-xf", "-"],
                stdin=zstd_proc.stdout,
            )
            assert zstd_proc.stdout is not None
            zstd_proc.stdout.close()
            assert zstd_proc.stdin is not None
            zstd_proc.stdin.write(raw_zst)
            zstd_proc.stdin.close()
            trc = tar_proc.wait()
            zrc = zstd_proc.wait()
            if zrc != 0 or (trc != 0 and sys.platform != "darwin"):
                raise RuntimeError(
                    f"Unpack failed for {artifact_name}/{entry} (zstd={zrc}, tar={trc})"
                )
    return len(zip_bytes)


def sync_wave(
    plan_path: Path,
    wave_idx: int,
    build_dir: Path,
    *,
    skip_shard: str | None = None,
    timeout_s: int = 1500,
    max_workers: int = 6,
) -> float:
    """Wait for all wave ``wave_idx`` artifacts and unpack them in parallel."""
    plan = json.loads(plan_path.read_text(encoding="utf-8"))
    if wave_idx >= len(plan["waves"]):
        return 0.0
    shard_ids: list[str] = plan["waves"][wave_idx]
    expected = {f"lean-out-{sid}": sid for sid in shard_ids}
    if not expected:
        return 0.0

    repo = os.environ["GITHUB_REPOSITORY"]
    run_id = os.environ["GITHUB_RUN_ID"]
    token = os.environ["GH_TOKEN"]
    build_dir.mkdir(parents=True, exist_ok=True)

    t0 = time.monotonic()
    deadline = t0 + timeout_s
    last_job_check = t0
    etag_cache: dict[str, tuple[str, dict]] = {}
    found: dict[str, int] = {}
    submitted: set[str] = set()
    futs = []
    total_bytes = 0

    with ThreadPoolExecutor(max_workers=max_workers) as pool:
        polls = 0
        poll = _ArtifactPoll(1.5)
        while True:
            polls += 1
            arts, min_rem = _list_run_artifacts(
                repo, run_id, token, etag_cache=etag_cache, expected=expected
            )
            found = {name: arts[name] for name in expected if name in arts}
            for name, aid in sorted(found.items()):
                if name not in submitted and expected[name] != skip_shard:
                    submitted.add(name)
                    futs.append(
                        pool.submit(
                            _download_and_unpack_artifact, repo, aid, name, token, build_dir
                        )
                    )
            if len(found) == len(expected):
                break
            now = time.monotonic()
            if now >= deadline:
                missing = sorted(set(expected) - set(found))
                raise TimeoutError(
                    f"Timed out waiting for wave {wave_idx} artifacts: {missing[:5]}"
                )
            if now - last_job_check >= 60.0:
                _check_worker_failures(repo, run_id, token, etag_cache=etag_cache)
                last_job_check = now
            time.sleep(min(deadline - now, poll.next_delay(
                len(found), min_rem, len(expected) - len(found))))

        wait_s = time.monotonic() - t0
        t_tail = time.monotonic()
        for fut in as_completed(futs):
            total_bytes += fut.result()
        dl_s = time.monotonic() - t_tail

    print(
        f"Synced wave {wave_idx}: {len(submitted)}/{len(expected)} archives "
        f"({total_bytes / (1024 * 1024):.1f} MiB) in wait={wait_s:.1f}s + tail_dl/unpack={dl_s:.1f}s",
        flush=True,
    )
    return time.monotonic() - t0


def _print_plan_summary(prefix: str, plan: dict) -> None:
    s = plan["summary"]
    per_w = " + ".join(
        f"{ws['wave']}:{ws['max_wall_s']}s({ws['min_wall_s']}..{ws['max_wall_s']},{ws['dup']}x,{ws['modules']})"
        for ws in s["per_wave"]
    )
    digest_payload = [
        (sid, plan["shards"][sid]["targets"], plan["shards"][sid]["upload_modules"])
        for w in plan["waves"]
        for sid in w
    ]
    silo_parts: list[str] = []
    for silo_info in _plan_silos(plan):
        sid = str(silo_info["shard_id"])
        digest_payload.append(
            (sid, plan["shards"][sid]["targets"], plan["shards"][sid]["upload_modules"])
        )
        silo_parts.append(
            f"{sid}({silo_info['modules']}m,{silo_info['est_wall_s']}s"
            f"@{silo_info['vm_speed']}x)"
        )
    silo_str = (", silos=[" + ", ".join(silo_parts) + "]") if silo_parts else ""
    digest = hashlib.sha256(
        json.dumps(digest_payload, separators=(",", ":")).encode("utf-8")
    ).hexdigest()[:12]
    print(
        f"{prefix} [{digest}] {plan['total_modules']} modules ({plan['chosen_params']}): "
        f"workers={s['workers']}, waves={s['num_waves']} "
        f"({s['waves_build_wall_s']}s + {s['waves_sync_s']}s sync){silo_str}, "
        f"merge={s['merge_count']} ({s['merge_est_wall_s']}s)\n  {per_w}",
        flush=True,
    )


def merge_stream(
    plan_path: Path,
    lean_dir: Path,
    *,
    timings_path: Path | None = DEFAULT_TIMINGS_PATH,
    timeout_s: int = 1500,
) -> None:
    """Stream all waves, rebalance identically after w0/w1/w2, and lint w0..W-2."""
    build_dir = lean_dir / ".lake" / "build"
    build_dir.mkdir(parents=True, exist_ok=True)
    plan = json.loads(plan_path.read_text(encoding="utf-8"))
    speeds_dir = build_dir / "_ci_speeds"

    def _lint_wave(wi: int) -> None:
        lint_mods = plan["wave_lint"].get(f"w{wi}", [])
        if not lint_mods:
            return
        t_lint = time.monotonic()
        lst_path = Path(f"/tmp/wave-{wi}-lint.txt")
        lst_path.write_text("\n".join(lint_mods) + "\n", encoding="utf-8")
        print(
            f"Linting wave {wi} ({len(lint_mods)} modules) while wave {wi + 1} builds...",
            flush=True,
        )
        proc = subprocess.run(
            [
                "lake",
                "env",
                "python3",
                "../tools/lean_solution_lint.py",
                "--only",
                "--from-file",
                str(lst_path),
            ],
            cwd=str(lean_dir),
        )
        if proc.returncode != 0:
            raise RuntimeError(f"Wave {wi} lint failed with exit code {proc.returncode}")
        print(
            f"Wave {wi} lint passed in {time.monotonic() - t_lint:.1f}s",
            flush=True,
        )

    wi = 0
    while wi < int(plan["num_waves"]):
        sync_wave(plan_path, wi, build_dir, timeout_s=timeout_s)
        # Rebalance identically to workers after Waves 0, 1, and 2 whenever more waves remain.
        if wi in (0, 1, 2) and wi + 1 < int(plan["num_waves"]):
            if speeds_dir.is_dir() and any(speeds_dir.glob(f"w{wi}-*.json")):
                plan = rebalance_plan(
                    plan_path,
                    lean_dir,
                    build_dir,
                    plan_path,
                    after_wave=wi,
                    timings_path=timings_path,
                )
                _print_plan_summary(f"Merge rebalanced (after w{wi})", plan)
        _lint_wave(wi)
        wi += 1

    repo = os.environ["GITHUB_REPOSITORY"]
    run_id = os.environ["GITHUB_RUN_ID"]
    token = os.environ["GH_TOKEN"]
    _check_worker_failures(repo, run_id, token)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    sub = ap.add_subparsers(dest="cmd", required=True)

    p_plan = sub.add_parser("plan", help="Compute persistent multi-wave shard plan JSON")
    p_plan.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_plan.add_argument("--out", type=Path, required=True)
    p_plan.add_argument("--github-output", type=Path, default=None)
    p_plan.add_argument("--workers", type=int, default=19)
    p_plan.add_argument("--max-waves", type=int, default=9)
    p_plan.add_argument("--timings", type=Path, default=DEFAULT_TIMINGS_PATH)

    p_hw = sub.add_parser("has-wave", help="Exit 0 iff wave index exists in plan")
    p_hw.add_argument("--plan", type=Path, required=True)
    p_hw.add_argument("--wave", type=int, required=True)

    p_has = sub.add_parser("has-shard", help="Exit 0 iff shard exists in plan")
    p_has.add_argument("--plan", type=Path, required=True)
    p_has.add_argument("--shard", required=True)

    p_targ = sub.add_parser("targets", help="Print Lake build targets for a shard")
    p_targ.add_argument("--plan", type=Path, required=True)
    p_targ.add_argument("--shard", required=True)

    p_lint = sub.add_parser("lint-targets", help="Print owned lint modules for a shard or 'merge'")
    p_lint.add_argument("--plan", type=Path, required=True)
    p_lint.add_argument("--shard", required=True)

    p_wlint = sub.add_parser("wave-lint-targets", help="Print wave_lint modules for wave N")
    p_wlint.add_argument("--plan", type=Path, required=True)
    p_wlint.add_argument("--wave", type=int, required=True)

    p_hsilo = sub.add_parser("has-silo", help="Exit 0 iff plan defines a barrier-free silo")
    p_hsilo.add_argument("--plan", type=Path, required=True)

    p_isilo = sub.add_parser("is-silo", help="Exit 0 iff worker W owns the barrier-free silo")
    p_isilo.add_argument("--plan", type=Path, required=True)
    p_isilo.add_argument("--worker", required=True)

    p_sshard = sub.add_parser("silo-shard", help="Print the silo shard ID (optionally for worker W)")
    p_sshard.add_argument("--plan", type=Path, required=True)
    p_sshard.add_argument("--worker", default=None)

    p_wrejoin = sub.add_parser(
        "worker-rejoin-wave",
        help="Print the wave index (>= 5) where silo worker W rejoins the wave pool, or 0",
    )
    p_wrejoin.add_argument("--plan", type=Path, required=True)
    p_wrejoin.add_argument("--worker", required=True)

    p_sready = sub.add_parser("silos-ready", help="Exit 0 iff all silo artifacts are already uploaded")
    p_sready.add_argument("--plan", type=Path, required=True)
    p_sready.add_argument("--max-wait", type=float, default=0.0)
    p_sready.add_argument("--stop-if-wave", type=int, default=None)

    p_wait = sub.add_parser(
        "wait-wave", help="Wait via ETag-cached polling until wave or silo artifacts are ready"
    )
    p_wait.add_argument("--plan", type=Path, required=True)
    p_wait.add_argument("--wave", type=int, default=None)
    p_wait.add_argument("--silo", action="store_true")
    p_wait.add_argument("--timeout", type=int, default=1500)
    p_wait.add_argument("--poll", type=float, default=2.5)

    p_turn = sub.add_parser("wait-turn", help="Wait until there are runners for a cold build")
    p_turn.add_argument("--timeout", type=float, default=18000.0)

    p_unpack = sub.add_parser(
        "unpack-wave", help="Unpack downloaded .tar.zst archives for a wave or silo"
    )
    p_unpack.add_argument("--plan", type=Path, required=True)
    p_unpack.add_argument("--dir", type=Path, required=True)
    p_unpack.add_argument("--build-dir", type=Path, default=Path("lean/.lake/build"))
    p_unpack.add_argument("--wave", type=int, default=None)
    p_unpack.add_argument("--silo", action="store_true")
    p_unpack.add_argument("--skip-shard", default=None)
    p_unpack.add_argument("--no-cleanup", action="store_true")

    sub.add_parser("check-failures", help="Check whether any Lean worker job has failed")

    p_rec = sub.add_parser("record-speed", help="Record live VM speed ratio from a wave log")
    p_rec.add_argument("--plan", type=Path, required=True)
    p_rec.add_argument("--shard", required=True)
    p_rec.add_argument("--log", type=Path, required=True)
    p_rec.add_argument("--build-dir", type=Path, default=Path("lean/.lake/build"))
    p_rec.add_argument("--wave", type=int, default=None)
    p_rec.add_argument("--wall-s", type=float, default=None)
    p_rec.add_argument("--timings", type=Path, default=DEFAULT_TIMINGS_PATH)

    p_reb = sub.add_parser("rebalance", help="Re-pack remaining waves using live VM speeds")
    p_reb.add_argument("--plan", type=Path, required=True)
    p_reb.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_reb.add_argument("--build-dir", type=Path, default=Path("lean/.lake/build"))
    p_reb.add_argument("--out", type=Path, required=True)
    p_reb.add_argument("--after-wave", type=int, default=0)
    p_reb.add_argument("--timings", type=Path, default=DEFAULT_TIMINGS_PATH)

    p_pack = sub.add_parser("pack", help="Pack a shard's owned outputs into .tar.zst")
    p_pack.add_argument("--plan", type=Path, required=True)
    p_pack.add_argument("--shard", required=True)
    p_pack.add_argument("--build-dir", type=Path, default=Path("lean/.lake/build"))
    p_pack.add_argument("--out", type=Path, required=True)

    p_sync = sub.add_parser("sync-wave", help="Wait for and unpack a completed wave's artifacts")
    p_sync.add_argument("--plan", type=Path, required=True)
    p_sync.add_argument("--wave", type=int, required=True)
    p_sync.add_argument("--build-dir", type=Path, default=Path("lean/.lake/build"))
    p_sync.add_argument("--skip-shard", default=None)
    p_sync.add_argument("--timeout", type=int, default=1500)

    p_merge = sub.add_parser(
        "merge-stream", help="Stream all waves into lean/.lake/build and lint waves 0..W-2"
    )
    p_merge.add_argument("--plan", type=Path, required=True)
    p_merge.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_merge.add_argument("--timings", type=Path, default=DEFAULT_TIMINGS_PATH)
    p_merge.add_argument("--timeout", type=int, default=1500)

    p_cold = sub.add_parser(
        "decide-cold",
        help="Estimate warm single-runner rebuild cost vs a base ref and decide cold vs warm",
    )
    p_cold.add_argument("--base", required=True)
    p_cold.add_argument("--head", default="HEAD")
    p_cold.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_cold.add_argument("--timings", type=Path, default=DEFAULT_TIMINGS_PATH)
    p_cold.add_argument("--max-direct-files", type=int, default=COLD_MAX_DIRECT_FILES)
    p_cold.add_argument("--max-impacted-modules", type=int, default=COLD_MAX_IMPACTED_MODULES)
    p_cold.add_argument("--max-wall-s", type=float, default=COLD_MAX_WALL_S)
    p_cold.add_argument("--github-output", type=Path, default=None)
    p_cold.add_argument("--json", action="store_true")

    args = ap.parse_args(argv)

    if args.cmd == "plan":
        plan = compute_plan(
            args.lean_dir,
            workers=args.workers,
            max_waves=args.max_waves,
            timings_path=args.timings,
        )
        args.out.parent.mkdir(parents=True, exist_ok=True)
        args.out.write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
        _print_plan_summary("Planned", plan)
        if args.github_output is not None:
            with args.github_output.open("a", encoding="utf-8") as f:
                f.write(f"workers_matrix={json.dumps(plan['workers'])}\n")
                f.write(f"num_waves={plan['num_waves']}\n")
        return 0

    if args.cmd == "has-wave":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        return 0 if 0 <= args.wave < int(plan["num_waves"]) else 1

    if args.cmd == "has-shard":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        return 0 if args.shard in plan["shards"] else 1

    if args.cmd == "targets":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        print(" ".join(plan["shards"][args.shard]["targets"]))
        return 0

    if args.cmd == "lint-targets":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        if args.shard == "merge":
            mods = plan["merge"]["lint_modules"]
        elif args.shard == "merge-pre":
            merge_mods = set(plan["merge"]["modules"])
            mods = [m for m in plan["merge"]["lint_modules"] if m not in merge_mods]
        elif args.shard == "merge-post":
            merge_mods = set(plan["merge"]["modules"])
            mods = [m for m in plan["merge"]["lint_modules"] if m in merge_mods]
        else:
            mods = plan["shards"][args.shard]["lint_modules"]
        for m in mods:
            print(m)
        return 0

    if args.cmd == "wave-lint-targets":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        for m in plan.get("wave_lint", {}).get(f"w{args.wave}", []):
            print(m)
        return 0

    if args.cmd == "has-silo":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        return 0 if _plan_silos(plan) else 1

    if args.cmd == "is-silo":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        for silo_info in _plan_silos(plan):
            if str(silo_info.get("worker", "")) == str(args.worker):
                return 0
        return 1

    if args.cmd == "silo-shard":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        silos = _plan_silos(plan)
        if args.worker is not None:
            for silo_info in silos:
                if str(silo_info.get("worker", "")) == str(args.worker):
                    print(silo_info["shard_id"])
                    return 0
            return 1
        if silos:
            print(silos[0]["shard_id"])
            return 0
        return 1

    if args.cmd == "worker-rejoin-wave":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        for silo_info in _plan_silos(plan):
            if str(silo_info.get("worker", "")) == str(args.worker):
                rw = silo_info.get("rejoin_wave")
                print(int(rw) if rw is not None else 0)
                return 0
        print(0)
        return 0

    if args.cmd == "silos-ready":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        expected = _expected_artifacts(plan, silo=True)
        if not expected:
            return 1
        stop_wave = (
            _expected_artifacts(plan, wave_idx=args.stop_if_wave)
            if args.stop_if_wave is not None
            else {}
        )
        repo = os.environ["GITHUB_REPOSITORY"]
        run_id = os.environ["GITHUB_RUN_ID"]
        token = os.environ["GH_TOKEN"]
        etag_cache: dict[str, tuple[str, dict]] = {}
        deadline = time.monotonic() + max(0.0, float(args.max_wait))
        polls = 0
        while True:
            polls += 1
            arts, _ = _list_run_artifacts(repo, run_id, token, etag_cache=etag_cache)
            if all(name in arts for name in expected):
                if polls > 1:
                    time.sleep(0.5)
                return 0
            if stop_wave and all(name in arts for name in stop_wave):
                return 1
            rem = deadline - time.monotonic()
            if rem <= 0.0:
                return 1
            time.sleep(min(1.5, rem))

    if args.cmd == "wait-wave":
        if not args.silo and args.wave is None:
            ap.error("wait-wave requires --wave N or --silo")
        wait_wave(
            args.plan,
            wave_idx=args.wave,
            silo=args.silo,
            timeout_s=args.timeout,
            poll_s=args.poll,
        )
        return 0

    if args.cmd == "wait-turn":
        wait_turn(timeout_s=args.timeout)
        return 0

    if args.cmd == "unpack-wave":
        if not args.silo and args.wave is None:
            ap.error("unpack-wave requires --wave N or --silo")
        unpack_wave(
            args.plan,
            args.dir,
            args.build_dir,
            wave_idx=args.wave,
            silo=args.silo,
            skip_shard=args.skip_shard,
            cleanup=not args.no_cleanup,
        )
        return 0

    if args.cmd == "check-failures":
        _check_worker_failures(
            os.environ["GITHUB_REPOSITORY"],
            os.environ["GITHUB_RUN_ID"],
            os.environ["GH_TOKEN"],
        )
        return 0

    if args.cmd == "record-speed":
        rec = record_speed(
            args.plan,
            args.shard,
            args.log,
            args.build_dir,
            wave_idx=args.wave,
            wall_s=args.wall_s,
            timings_path=args.timings,
        )
        print(
            f"Recorded speed for {args.shard} (w{rec['wave_index']}/worker {rec['worker']}): "
            f"ratio={rec['speed_ratio']} (raw={rec['raw_ratio']}, "
            f"samples={rec['samples']}, method={rec['method']}, wall={rec['wall_s']}s)",
            flush=True,
        )
        return 0

    if args.cmd == "rebalance":
        plan = rebalance_plan(
            args.plan,
            args.lean_dir,
            args.build_dir,
            args.out,
            after_wave=args.after_wave,
            timings_path=args.timings,
        )
        _print_plan_summary(f"Rebalanced (after w{args.after_wave})", plan)
        return 0

    if args.cmd == "pack":
        n = pack_shard(args.plan, args.shard, args.build_dir, args.out)
        size_mb = args.out.stat().st_size / (1024 * 1024)
        print(f"Packed {args.shard}: {n} files -> {args.out} ({size_mb:.1f} MiB)")
        return 0

    if args.cmd == "sync-wave":
        sync_wave(
            args.plan,
            args.wave,
            args.build_dir,
            skip_shard=args.skip_shard,
            timeout_s=args.timeout,
        )
        return 0

    if args.cmd == "merge-stream":
        merge_stream(
            args.plan,
            args.lean_dir,
            timings_path=args.timings,
            timeout_s=args.timeout,
        )
        return 0

    if args.cmd == "decide-cold":
        res = estimate_warm_rebuild(
            args.lean_dir,
            args.base,
            args.head,
            timings_path=args.timings,
            max_direct_files=args.max_direct_files,
            max_impacted_modules=args.max_impacted_modules,
            max_wall_s=args.max_wall_s,
        )
        if args.github_output is not None:
            with args.github_output.open("a", encoding="utf-8") as f:
                f.write(f"cold={'true' if res['cold'] else 'false'}\n")
        if args.json:
            print(json.dumps(res, indent=2))
        else:
            mode = "cold parallel sharded mode" if res["cold"] else "warm single-runner incremental mode"
            reason_str = f" ({'; '.join(res['reasons'])})" if res["reasons"] else ""
            fanout_str = ""
            if res["top_fanout"]:
                top = ", ".join(
                    f"{item['module']}={item['downstream']}" for item in res["top_fanout"][:3]
                )
                fanout_str = f"; top fanout: {top}"
            print(
                f"Rebuild estimate vs {args.base}: {res['direct_files']} direct .lean files "
                f"({res['interface_modules']} interface-changing), "
                f"{res['impacted_modules']} impacted modules, "
                f"est {res['est_cpu_s']}s CPU / {res['est_wall_s']}s wall on 1 runner"
                f"{fanout_str} -> {mode}{reason_str}.",
                flush=True,
            )
        return 0

    return 2


if __name__ == "__main__":
    raise SystemExit(main())
