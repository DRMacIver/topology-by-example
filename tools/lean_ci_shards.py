"""Dynamic persistent multi-wave DAG sharder and artifact sync for cold Lean CI.

Reads ``lean/lakefile.toml``, the live ``lean/`` import graph, and optional measured
per-module timings (``tools/lean_ci_timings.json``) to partition the default Lean
build into ``W`` sequential waves (auto-tuned across 5..7 waves) executed by ``N``
persistent worker runners (default 19) alongside 1 pipelined Merge+Lint runner
(20 concurrent jobs total, matching GitHub Actions' public-repo runner limit):

- Persistent workers (``00`` .. ``18``) boot once at ``t=0``, restore the Lean/Mathlib
  SquashFS cache once, and execute waves ``0 .. W-1`` in order, syncing only newly
  produced wave artifacts between waves via the GitHub Actions REST API.
- The Merge job (``Lean (lake build --wfail, lake lint)``) boots in parallel with
  Wave 0, streams each completed wave as it arrives, lints intermediate waves
  ``0 .. W-2`` on its own CPUs while workers compile waves ``1 .. W-1``, and after
  the final wave builds only the tiny root aggregators (~6 modules) before running
  post-build verification checks in parallel.
- Final-wave linting is distributed across final-wave workers inversely proportional
  to each worker's build load, and runs before final-wave upload, so completion of
  all final-wave artifacts guarantees every build and worker lint passed.

Every buildable module has exactly one canonical upload owner, and every
``TopologyByExample.*`` module has exactly one canonical lint owner.

Stdlib-only (Python 3.11+) so CI planning and artifact sync need no virtual env.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor, as_completed
import heapq
import io
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time
import tomllib
import urllib.error
import urllib.parse
import urllib.request
import zipfile

IMPORT_RE = re.compile(
    r"^\s*(?:public\s+|meta\s+)*(?:import\s+(?:all\s+)?)([A-Za-z0-9_.]+)",
    re.MULTILINE,
)

# Minimal set of tiny high-fanin root aggregators left for the final Merge job.
MERGE_SEED_EXACT = frozenset({
    "TopologyByExample",
    "TopologyByExample.OpenProblems",
    "TopologyByExample.OpenProblems.Solutions",
    "TopologyByExample.OpenProblems.Resolved.MultiCatLayer045",
    "TopologyByExample.OpenProblems.Resolved.MultiCatLayer023",
    "TopologyByExample.StudyCertificates",
})

DEFAULT_TIMINGS_PATH = Path(__file__).resolve().with_name("lean_ci_timings.json")
EFF_CORES_PER_RUNNER = 3.2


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
        for p in sorted(sd.rglob("*.lean")):
            rel = p.relative_to(sd)
            parts = list(rel.with_suffix("").parts)
            if not parts or parts[0].startswith(".") or "Wip" in parts:
                continue
            mod = ".".join(parts)
            mod_to_path.setdefault(mod, p)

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


def _build_graph(
    mod_to_path: dict[str, Path], root_globs: set[str]
) -> tuple[set[str], dict[str, set[str]], dict[str, set[str]], dict[str, int]]:
    """Return reachable modules, forward deps, reverse deps, and line counts."""
    raw_deps: dict[str, set[str]] = {}
    lines_map: dict[str, int] = {}

    for m, p in mod_to_path.items():
        text = p.read_text(encoding="utf-8", errors="ignore")
        lines_map[m] = text.count("\n") + 1
        ds: set[str] = set()
        for imp in IMPORT_RE.findall(text):
            if imp in mod_to_path and imp != m:
                ds.add(imp)
        raw_deps[m] = ds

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


def _topo_order(nodes: set[str], deps: dict[str, set[str]]) -> list[str]:
    indeg = {u: sum(1 for v in deps[u] if v in nodes) for u in nodes}
    rev: dict[str, list[str]] = defaultdict(list)
    for u in nodes:
        for v in deps[u]:
            if v in nodes:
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
    return order


def _sim_4cpu(
    nodes: set[str], deps: dict[str, set[str]], cpu: dict[str, float]
) -> tuple[float, float, float]:
    """Simulate 4-core list scheduling on ``nodes`` -> ``(total_cpu, cp, wall)``."""
    if not nodes:
        return 0.0, 0.0, 0.0
    indeg: dict[str, int] = {}
    children: dict[str, list[str]] = defaultdict(list)
    for u in nodes:
        d = 0
        for v in deps[u]:
            if v in nodes:
                d += 1
                children[v].append(u)
        indeg[u] = d

    order = _topo_order(nodes, deps)
    rcp: dict[str, float] = {}
    for u in reversed(order):
        rcp[u] = cpu[u] + max((rcp[w] for w in children[u]), default=0.0)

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
            for w in children[du]:
                indeg[w] -= 1
                if indeg[w] == 0:
                    heapq.heappush(ready, (-rcp[w], w))

    tot = sum(cpu[u] for u in nodes)
    mcp = max(rcp.values(), default=0.0)
    wall = max(mcp, tot / EFF_CORES_PER_RUNNER, max_t)
    return tot, mcp, wall


def _cone_cpu_in(
    universe: set[str],
    order: list[str],
    deps: dict[str, set[str]],
    cpu: dict[str, float],
) -> tuple[dict[str, set[str]], dict[str, float]]:
    cmap: dict[str, set[str]] = {}
    for u in order:
        if u not in universe:
            continue
        c = {u}
        for v in deps[u]:
            if v in universe:
                c |= cmap[v]
        cmap[u] = c
    return cmap, {u: sum(cpu[x] for x in c) for u, c in cmap.items()}


def _pack_wave_balanced(
    wave_set: set[str],
    k: int,
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
    *,
    alpha: float = 14.0,
    refine_steps: int = 24,
) -> tuple[list[tuple[list[str], set[str]]], float]:
    """Pack ``wave_set`` into ``<= k`` balanced, overlap-aware shards."""
    if not wave_set or k <= 0:
        return [], 0.0

    sinks = sorted(u for u in wave_set if not (rdeps[u] & wave_set))
    cones = {u: _closure({u}, deps, wave_set) for u in sinks}
    ccpu = {u: sum(cpu[x] for x in cones[u]) for u in sinks}
    uniq_cpu = sum(cpu[x] for x in wave_set)
    num_shards = min(k, len(sinks))
    target = (uniq_cpu / num_shards) * 1.15

    # 1. Overlap-penalized farthest-point seeding.
    seeds: list[str] = []
    covered: set[str] = set()
    remaining = sorted(sinks, key=lambda u: (-ccpu[u], u))
    for i in range(num_shards):
        if i == 0:
            best_u = remaining[0]
        else:
            cands = remaining[:100]

            def _seed_key(u: str) -> tuple[float, float, str]:
                marg = sum(cpu[x] for x in (cones[u] - covered))
                ov = ccpu[u] - marg
                return (marg - 1.5 * ov, marg, u)

            best_u = max(cands, key=_seed_key)
        seeds.append(best_u)
        covered |= cones[best_u]
        remaining.remove(best_u)

    shard_sinks: list[list[str]] = [[u] for u in seeds]
    shard_nodes: list[set[str]] = [set(cones[u]) for u in seeds]
    shard_cpu: list[float] = [ccpu[u] for u in seeds]

    # 2. Overlap-biased assignment for remaining sinks.
    for u in remaining:
        cu = cones[u]
        best_i = 0
        best_sc = float("inf")
        for i in range(num_shards):
            added = cu - shard_nodes[i]
            add_cpu = sum(cpu[x] for x in added)
            new_cpu = shard_cpu[i] + add_cpu
            over = max(0.0, new_cpu - target)
            sc = over * 8.0 + new_cpu * 0.35 + add_cpu * alpha
            if sc < best_sc:
                best_sc = sc
                best_i = i
        shard_sinks[best_i].append(u)
        shard_nodes[best_i] |= cu
        shard_cpu[best_i] = sum(cpu[x] for x in shard_nodes[best_i])

    # 3. Local-search refinement minimizing simulated runner wall time.
    times = [_sim_4cpu(shard_nodes[i], deps, cpu)[2] for i in range(num_shards)]
    for _ in range(refine_steps):
        hi = max(range(num_shards), key=lambda i: times[i])
        if len(shard_sinks[hi]) <= 1:
            break
        cur_max = times[hi]
        cands = sorted(range(num_shards), key=lambda j: times[j])[:7]
        best_move = None
        for u in list(shard_sinks[hi]):
            nhc: set[str] = set()
            for v in shard_sinks[hi]:
                if v != u:
                    nhc |= cones[v]
            if len(nhc) == len(shard_nodes[hi]):
                continue
            nht = _sim_4cpu(nhc, deps, cpu)[2]
            if nht >= cur_max - 0.5:
                continue
            for j in cands:
                if j == hi:
                    continue
                njc = shard_nodes[j] | cones[u]
                njt = _sim_4cpu(njc, deps, cpu)[2]
                new_pair = max(nht, njt)
                if new_pair < cur_max - 0.5 and (
                    best_move is None or new_pair < best_move[0]
                ):
                    best_move = (new_pair, u, j, nhc, nht, njc, njt)
        if best_move is None:
            break
        _, u, j, nhc, nht, njc, njt = best_move
        shard_sinks[hi].remove(u)
        shard_sinks[j].append(u)
        shard_nodes[hi] = nhc
        shard_nodes[j] = njc
        shard_cpu[hi] = sum(cpu[x] for x in nhc)
        shard_cpu[j] = sum(cpu[x] for x in njc)
        times[hi] = nht
        times[j] = njt

    packed = [
        (sorted(shard_sinks[i]), shard_nodes[i])
        for i in range(num_shards)
        if shard_sinks[i]
    ]
    return packed, max(times, default=0.0)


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
        chosen = min(builders[m], key=lambda sid: (owner_load[sid], sid))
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


def _assign_final_wave_lint(shards: list[dict], cpu: dict[str, float]) -> None:
    """Assign final-wave ``TopologyByExample.*`` lints inversely to build wall time."""
    if not shards:
        return
    tbe_mods = sorted(
        (
            m
            for s in shards
            for m in s["upload_modules"]
            if m.startswith("TopologyByExample.")
        ),
        key=lambda m: (-cpu[m], m),
    )
    if not tbe_mods:
        return
    # Note: a worker can lint any module in the final wave only if that module is
    # ALREADY present in its local .lake/build (which means it built it!).
    # So each module m must be linted by one of the shards that built m (i.e. m in _nodes).
    builders: dict[str, list[dict]] = defaultdict(list)
    for s in shards:
        for m in s["_nodes"]:
            if m.startswith("TopologyByExample."):
                builders[m].append(s)

    # Estimate total wall = est_wall_s + lint_time (~0.15s per module).
    load: dict[str, float] = {s["id"]: float(s["est_wall_s"]) for s in shards}
    lint_map: dict[str, list[str]] = {s["id"]: [] for s in shards}
    for m in tbe_mods:
        cands = builders.get(m) or shards
        chosen = min(cands, key=lambda s: (load[s["id"]], s["id"]))
        lint_map[chosen["id"]].append(m)
        load[chosen["id"]] += max(0.08, min(0.6, cpu[m] * 0.04))

    for s in shards:
        lm = sorted(lint_map[s["id"]])
        s["lint_modules"] = lm
        s["lint_count"] = len(lm)


def _peel_waves(
    main_pool: set[str],
    workers: int,
    wave_specs: list[tuple[float, float]],
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    cpu: dict[str, float],
    *,
    alpha: float = 14.0,
    refine_steps: int = 16,
) -> tuple[list[tuple[set[str], list[tuple[list[str], set[str]]], float]], float]:
    """Peel downward-closed waves from ``main_pool`` and pack each onto ``workers``."""
    rem = set(main_pool)
    results: list[tuple[set[str], list[tuple[list[str], set[str]]], float]] = []
    total_build = 0.0

    for h_k, c_k in wave_specs:
        if not rem:
            break
        order = _topo_order(rem, deps)
        fcp: dict[str, float] = {}
        for u in order:
            fcp[u] = cpu[u] + max((fcp[v] for v in deps[u] if v in rem), default=0.0)
        _, cone_c = _cone_cpu_in(rem, order, deps, cpu)
        wk = {u for u in rem if fcp[u] <= h_k and cone_c[u] <= c_k}
        if not wk:
            wk = {u for u in rem if not (deps[u] & rem)}
        packed, wall = _pack_wave_balanced(
            wk, workers, deps, rdeps, cpu, alpha=alpha, refine_steps=refine_steps
        )
        results.append((wk, packed, wall))
        total_build += wall
        rem -= wk

    if rem:
        packed, wall = _pack_wave_balanced(
            rem, workers, deps, rdeps, cpu, alpha=alpha, refine_steps=refine_steps + 6
        )
        results.append((rem, packed, wall))
        total_build += wall

    sync_cost = max(0, len(results) - 1) * 9.0
    return results, total_build + sync_cost


def compute_plan(
    lean_dir: Path,
    *,
    workers: int = 19,
    max_waves: int = 7,
    timings_path: Path | None = DEFAULT_TIMINGS_PATH,
) -> dict:
    """Compute a complete, verified persistent multi-wave shard plan."""
    mod_to_path, root_globs = _discover_modules(lean_dir)
    all_mods, deps, rdeps, lines_map = _build_graph(mod_to_path, root_globs)
    timings = _load_timings(timings_path)
    cpu = {m: _estimate_cpu(m, lines_map[m], timings) for m in all_mods}

    # 1. Minimal merge set: tiny root/leaf aggregators + upward closure.
    merge_seeds = {m for m in all_mods if m in MERGE_SEED_EXACT}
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
        # Degenerate tiny test graph where every module is a merge seed.
        main_pool = set(all_mods)
        merge_set = set()

    order = _topo_order(main_pool, deps)
    fcp: dict[str, float] = {}
    for u in order:
        fcp[u] = cpu[u] + max((fcp[v] for v in deps[u] if v in main_pool), default=0.0)
    max_cp = max(fcp.values(), default=0.0)

    # 2. Auto-tune persistent wave slicing.
    if len(main_pool) <= 30 or max_cp <= 20.0:
        packed0, wall0 = _pack_wave_balanced(
            main_pool, workers, deps, rdeps, cpu, refine_steps=5
        )
        wave_results = [(set(main_pool), packed0, wall0)]
        chosen_params: dict = {"mode": "small", "num_waves": 1}
    else:
        # Scale candidate wave heights proportionally to max_cp (reference ~360s).
        s = max(0.4, max_cp / 360.0)
        candidates: list[tuple[str, list[tuple[float, float]], float]] = [
            (
                "5W-balanced",
                [(26 * s, 68 * s), (60 * s, 170 * s), (86 * s, 255 * s), (116 * s, 370 * s)],
                14.0,
            ),
            (
                "6W-balanced",
                [
                    (22 * s, 55 * s),
                    (50 * s, 140 * s),
                    (66 * s, 185 * s),
                    (82 * s, 235 * s),
                    (104 * s, 315 * s),
                ],
                14.0,
            ),
            (
                "6W-shallow",
                [
                    (19 * s, 46 * s),
                    (46 * s, 125 * s),
                    (64 * s, 180 * s),
                    (82 * s, 240 * s),
                    (106 * s, 330 * s),
                ],
                16.0,
            ),
            (
                "6W-wide",
                [
                    (25 * s, 65 * s),
                    (54 * s, 150 * s),
                    (72 * s, 205 * s),
                    (90 * s, 265 * s),
                    (112 * s, 350 * s),
                ],
                14.0,
            ),
            (
                "7W-balanced",
                [
                    (17 * s, 40 * s),
                    (39 * s, 102 * s),
                    (55 * s, 152 * s),
                    (69 * s, 198 * s),
                    (84 * s, 250 * s),
                    (104 * s, 325 * s),
                ],
                15.0,
            ),
        ]
        # Filter candidates that fit within max_waves.
        candidates = [c for c in candidates if len(c[1]) + 1 <= max_waves]
        best_score = float("inf")
        best_res = None
        best_name = ""
        for cname, specs, alpha in candidates:
            res, score = _peel_waves(
                main_pool,
                workers,
                specs,
                deps,
                rdeps,
                cpu,
                alpha=alpha,
                refine_steps=8,
            )
            if score < best_score:
                best_score = score
                best_res = res
                best_name = cname
        assert best_res is not None
        # Final polish pass on the winning wave partition with extra refinement steps.
        wave_results = []
        for wk, _, _ in best_res:
            pk, wl = _pack_wave_balanced(
                wk, workers, deps, rdeps, cpu, alpha=14.0, refine_steps=24
            )
            wave_results.append((wk, pk, wl))
        chosen_params = {
            "mode": best_name,
            "num_waves": len(wave_results),
            "max_cp_s": round(max_cp, 1),
            "est_waves_plus_sync_s": round(best_score, 1),
        }

    num_waves = len(wave_results)
    worker_ids = [f"{i:02d}" for i in range(workers)]

    def _mk_shard(sid: str, wave_idx: int, worker_id: str, targets: list[str], nodes: set[str]) -> dict:
        tot, mcp, wall = _sim_4cpu(nodes, deps, cpu)
        return {
            "id": sid,
            "wave": f"w{wave_idx}",
            "wave_index": wave_idx,
            "worker": worker_id,
            "targets": targets,
            "build_count": len(nodes),
            "est_cpu_s": round(tot, 1),
            "est_cp_s": round(mcp, 1),
            "est_wall_s": round(wall, 1),
            "_nodes": nodes,
        }

    owned: set[str] = set()
    all_shards: list[dict] = []
    waves_map: list[list[str]] = []
    wave_lint: dict[str, list[str]] = {}
    wave_summaries: list[dict] = []

    for wi, (wk, packed, _) in enumerate(wave_results):
        # Sort shards in wave by descending wall so worker 00..K-1 assignment is deterministic.
        packed_sorted = sorted(
            packed,
            key=lambda item: (-_sim_4cpu(item[1], deps, cpu)[2], item[0]),
        )
        w_records = [
            _mk_shard(f"w{wi}-{worker_ids[i]}", wi, worker_ids[i], targs, nodes)
            for i, (targs, nodes) in enumerate(packed_sorted)
        ]
        owned = _assign_disjoint_owners(w_records, owned, cpu)

        if wi < num_waves - 1:
            # Intermediate wave: pipelined Merge lints these modules during wave wi+1.
            wave_lint[f"w{wi}"] = sorted(
                m
                for s in w_records
                for m in s["upload_modules"]
                if m.startswith("TopologyByExample.")
            )
        else:
            # Final wave: workers lint inversely proportional to their build wall.
            _assign_final_wave_lint(w_records, cpu)
            wave_lint[f"w{wi}"] = []

        w_walls = [s["est_wall_s"] for s in w_records]
        w_comp = sum(s["est_cpu_s"] for s in w_records)
        w_uniq = sum(cpu[m] for m in wk)
        wave_summaries.append({
            "wave": f"w{wi}",
            "shards": len(w_records),
            "modules": len(wk),
            "min_wall_s": round(min(w_walls, default=0.0), 1),
            "max_wall_s": round(max(w_walls, default=0.0), 1),
            "dup": round(w_comp / max(w_uniq, 1e-6), 2),
        })
        waves_map.append([s["id"] for s in w_records])
        all_shards.extend(w_records)

    merge_mods = sorted(all_mods - owned)
    merge_lint = [m for m in merge_mods if m.startswith("TopologyByExample.")]
    m_tot, m_cp, m_wall = _sim_4cpu(set(merge_mods), deps, cpu)

    for s in all_shards:
        del s["_nodes"]

    total_build_wall = sum(ws["max_wall_s"] for ws in wave_summaries)
    total_sync = max(0, num_waves - 1) * 9.0

    plan = {
        "schema_version": 2,
        "total_modules": len(all_mods),
        "workers": worker_ids,
        "num_waves": num_waves,
        "chosen_params": chosen_params,
        "summary": {
            "workers": workers,
            "num_waves": num_waves,
            "waves_build_wall_s": round(total_build_wall, 1),
            "waves_sync_s": round(total_sync, 1),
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
                raise AssertionError(f"Shard {sid} wave_index mismatch ({s['wave_index']} != {wi})")
            for m in s["upload_modules"]:
                if m in seen:
                    raise AssertionError(f"Module {m} owned by both {seen[m]} and {sid}")
                seen[m] = sid
                wave_mods[wi].add(m)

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

    # Verify strict topological closure wave-by-wave.
    cum: set[str] = set()
    for wi in range(num_waves):
        cum |= wave_mods[wi]
        for m in wave_mods[wi]:
            bad = deps[m] - cum
            if bad:
                raise AssertionError(
                    f"Wave {wi} module {m} depends outside waves 0..{wi}: {sorted(bad)[:5]}"
                )

    # Verify every TopologyByExample.* module is linted exactly once.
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
    """Create a ``.tar.zst`` archive of ``shard_id``'s owned outputs."""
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


def _github_api_json(url: str, token: str, retries: int = 4) -> dict:
    last_err: Exception | None = None
    for attempt in range(retries):
        req = urllib.request.Request(url, headers=_api_headers(token))
        try:
            with _HTTP_OPENER.open(req, timeout=30) as resp:
                return json.loads(resp.read().decode("utf-8"))
        except Exception as exc:
            last_err = exc
            if attempt + 1 < retries:
                time.sleep(min(8.0, 0.75 * (2**attempt)))
    raise RuntimeError(f"GitHub API GET failed for {url}: {last_err}")


def _list_run_artifacts(repo: str, run_id: str, token: str) -> dict[str, int]:
    """Return ``{artifact_name: artifact_id}`` for all non-expired artifacts in run."""
    out: dict[str, int] = {}
    page = 1
    while True:
        url = (
            f"https://api.github.com/repos/{repo}/actions/runs/{run_id}"
            f"/artifacts?per_page=100&page={page}"
        )
        data = _github_api_json(url, token)
        arts = data.get("artifacts", [])
        for a in arts:
            if not a.get("expired", False):
                out[str(a["name"])] = int(a["id"])
        if len(arts) < 100:
            break
        page += 1
    return out


def _check_worker_failures(repo: str, run_id: str, token: str) -> None:
    """Abort fast if any persistent Lean worker job has failed/cancelled."""
    page = 1
    failed: list[str] = []
    while True:
        url = (
            f"https://api.github.com/repos/{repo}/actions/runs/{run_id}"
            f"/jobs?per_page=100&page={page}"
        )
        data = _github_api_json(url, token)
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
    found: dict[str, int] = {}

    while True:
        arts = _list_run_artifacts(repo, run_id, token)
        found = {name: arts[name] for name in expected if name in arts}
        if len(found) == len(expected):
            break
        now = time.monotonic()
        if now >= deadline:
            missing = sorted(set(expected) - set(found))
            raise TimeoutError(
                f"Timed out waiting for wave {wave_idx} artifacts: {missing[:5]}"
            )
        if now - last_job_check >= 15.0:
            _check_worker_failures(repo, run_id, token)
            last_job_check = now
        time.sleep(2.0)

    wait_s = time.monotonic() - t0
    to_fetch = [
        (name, aid)
        for name, aid in sorted(found.items())
        if expected[name] != skip_shard
    ]
    t_dl = time.monotonic()
    total_bytes = 0
    with ThreadPoolExecutor(max_workers=max_workers) as pool:
        futs = [
            pool.submit(
                _download_and_unpack_artifact, repo, aid, name, token, build_dir
            )
            for name, aid in to_fetch
        ]
        for fut in as_completed(futs):
            total_bytes += fut.result()

    dl_s = time.monotonic() - t_dl
    print(
        f"Synced wave {wave_idx}: {len(to_fetch)}/{len(expected)} archives "
        f"({total_bytes / (1024 * 1024):.1f} MiB) in wait={wait_s:.1f}s + dl/unpack={dl_s:.1f}s",
        flush=True,
    )
    return time.monotonic() - t0


def merge_stream(
    plan_path: Path,
    lean_dir: Path,
    *,
    timeout_s: int = 1500,
) -> None:
    """Stream all waves into ``lean_dir/.lake/build`` and lint waves 0..W-2 in parallel."""
    plan = json.loads(plan_path.read_text(encoding="utf-8"))
    num_waves = int(plan["num_waves"])
    build_dir = lean_dir / ".lake" / "build"
    build_dir.mkdir(parents=True, exist_ok=True)

    for wi in range(num_waves):
        sync_wave(plan_path, wi, build_dir, timeout_s=timeout_s)
        lint_mods = plan["wave_lint"].get(f"w{wi}", [])
        if lint_mods:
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
    p_plan.add_argument("--max-waves", type=int, default=7)
    p_plan.add_argument("--timings", type=Path, default=DEFAULT_TIMINGS_PATH)

    p_has = sub.add_parser("has-shard", help="Exit 0 iff shard exists in plan")
    p_has.add_argument("--plan", type=Path, required=True)
    p_has.add_argument("--shard", required=True)

    p_targ = sub.add_parser("targets", help="Print Lake build targets for a shard")
    p_targ.add_argument("--plan", type=Path, required=True)
    p_targ.add_argument("--shard", required=True)

    p_lint = sub.add_parser("lint-targets", help="Print owned lint modules for a shard or 'merge'")
    p_lint.add_argument("--plan", type=Path, required=True)
    p_lint.add_argument("--shard", required=True)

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
    p_merge.add_argument("--timeout", type=int, default=1500)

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
        s = plan["summary"]
        per_w = " + ".join(
            f"{ws['wave']}:{ws['max_wall_s']}s({ws['min_wall_s']}..{ws['max_wall_s']},{ws['dup']}x)"
            for ws in s["per_wave"]
        )
        print(
            f"Planned {plan['total_modules']} modules ({plan['chosen_params']}): "
            f"workers={s['workers']}, waves={s['num_waves']} ({s['waves_build_wall_s']}s + {s['waves_sync_s']}s sync), "
            f"merge={s['merge_count']} ({s['merge_est_wall_s']}s)\n  {per_w}"
        )
        if args.github_output is not None:
            with args.github_output.open("a", encoding="utf-8") as f:
                f.write(f"workers_matrix={json.dumps(plan['workers'])}\n")
                f.write(f"num_waves={plan['num_waves']}\n")
        return 0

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
        else:
            mods = plan["shards"][args.shard]["lint_modules"]
        for m in mods:
            print(m)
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
        merge_stream(args.plan, args.lean_dir, timeout_s=args.timeout)
        return 0

    return 2


if __name__ == "__main__":
    raise SystemExit(main())
