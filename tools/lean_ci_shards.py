"""Dynamic 3-wave DAG sharder and artifact packer for parallel cold Lean CI builds.

Reads ``lean/lakefile.toml`` and the live ``lean/`` import graph to partition the
default Lean build into disjointly owned shards across:

- ``silos``: independent heavy sub-libraries (HSFormal+TauCeti, Vaught+OAI) that
  run from t=0 in parallel with Waves 0, 1, and 2.
- ``w0``: Wave 0 (shared high-fanout / critical-path foundation) running from t=0.
- ``w1``: Wave 1 (mid-level cones) starting as soon as ``w0`` finishes.
- ``w2``: Wave 2 (remaining non-silo-dependent modules) starting as soon as
  ``w1`` finishes.
- ``w0_lint`` / ``w1_lint``: parallel lint-only jobs that lint ``w0`` modules while
  ``w1`` builds and ``w1`` modules while ``w2`` builds, keeping linting off the
  critical path of intermediate build waves.
- ``merge``: small root/leaf aggregators (plus the tiny bridge modules that depend
  on ``silos``) built in the final Merge job.

Every buildable module has exactly one canonical upload owner shard, and every
``TopologyByExample`` module has exactly one canonical lint owner, so archives
never overwrite each other and every module is linted exactly once.

Stdlib-only (Python 3.11+) so CI planning needs no virtual environment.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
import heapq
import json
from pathlib import Path
import re
import subprocess
import tomllib

IMPORT_RE = re.compile(
    r"^\s*(?:public\s+|meta\s+)*(?:import\s+(?:all\s+)?)([A-Za-z0-9_.]+)",
    re.MULTILINE,
)

# Root/high-fanin aggregators left for the final Merge job (small own cost,
# huge transitive cones). Any module importing one of these (or importing a silo)
# is also placed in Merge to preserve upward closure and eliminate a w2-silo wave.
MERGE_SEED_EXACT = frozenset({
    "TopologyByExample",
    "TopologyByExample.Core",
    "TopologyByExample.Spaces",
    "TopologyByExample.Theorems",
    "TopologyByExample.Operators",
    "TopologyByExample.Axioms",
    "TopologyByExample.Forcing",
    "TopologyByExample.Cardinals",
    "TopologyByExample.Cardinals.FiniteProfileTables",
    "TopologyByExample.OpenProblems",
    "TopologyByExample.OpenProblems.Solutions",
    "TopologyByExample.OpenProblems.Links",
    "TopologyByExample.OpenProblems.Resolved.TheoryEngineBatch",
    "TopologyByExample.ForbiddenTriples.Generated.Sharpness",
    "TopologyByExample.StudyCertificates",
    "TopologyByExample.StudyCertificates.SmallEfimov",
    "TopologyByExample.StudyCertificates.CompactExtraProfiles",
    "TopologyByExample.StudyCertificates.LargeSequentialProfiles",
    "TopologyByExample.StudyCertificates.SmallTightProfiles",
})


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

    lean_resolved = lean_dir.resolve()
    non_root_dirs = [d for d in src_dirs if d != lean_resolved]
    mod_to_path: dict[str, Path] = {}

    for sd in non_root_dirs:
        if not sd.is_dir():
            continue
        for p in sorted(sd.rglob("*.lean")):
            rel = p.relative_to(sd)
            if any(part.startswith(".") or part == "Wip" for part in rel.parts):
                continue
            mod = ".".join(rel.with_suffix("").parts)
            mod_to_path[mod] = p

    for p in sorted(lean_resolved.rglob("*.lean")):
        rel = p.relative_to(lean_resolved)
        if any(part.startswith(".") or part in ("Textbooks", "Wip") for part in rel.parts):
            continue
        if any(p.resolve().is_relative_to(nrd) for nrd in non_root_dirs):
            continue
        mod = ".".join(rel.with_suffix("").parts)
        mod_to_path[mod] = p

    root_globs: set[str] = set()
    default_set = set(default_targets)
    for lib in libs:
        if lib.get("name") not in default_set:
            continue
        globs = lib.get("globs") or [lib["name"]]
        for g in globs:
            if g.endswith(".+"):
                prefix = g[:-1]
                for m in mod_to_path:
                    if m.startswith(prefix):
                        root_globs.add(m)
            elif g.endswith(".*"):
                prefix = g[:-1]
                for m in mod_to_path:
                    if m == g[:-2] or m.startswith(prefix):
                        root_globs.add(m)
            else:
                if g in mod_to_path:
                    root_globs.add(g)

    return mod_to_path, root_globs


def _build_graph(
    mod_to_path: dict[str, Path], root_globs: set[str]
) -> tuple[set[str], dict[str, set[str]], dict[str, set[str]], dict[str, int]]:
    """Parse imports and restrict to the transitive closure of ``root_globs``."""
    raw_deps: dict[str, set[str]] = {}
    lines_map: dict[str, int] = {}

    reachable: set[str] = set()
    stack = list(root_globs)
    while stack:
        m = stack.pop()
        if m in reachable or m not in mod_to_path:
            continue
        reachable.add(m)
        txt = mod_to_path[m].read_text(encoding="utf-8")
        lines_map[m] = len(txt.splitlines())
        ds: set[str] = set()
        for match in IMPORT_RE.finditer(txt):
            t = match.group(1)
            if t in mod_to_path and t != m:
                ds.add(t)
                if t not in reachable:
                    stack.append(t)
        raw_deps[m] = ds

    rdeps: dict[str, set[str]] = {m: set() for m in reachable}
    for m, ds in raw_deps.items():
        for d in ds:
            rdeps[d].add(m)

    return reachable, raw_deps, rdeps, lines_map


def _estimate_cpu(mod: str, lines: int) -> float:
    """Calibrated CI CPU-seconds estimate per module (4-CPU ubuntu-latest)."""
    if mod.startswith(("HSFormal", "TauCeti")):
        return 0.8 + lines * 0.0105
    if mod.startswith(("VaughtConjecture", "Palomar", "InfinitaryLogic", "OAI")):
        return 0.9 + lines * 0.0030
    if mod.startswith("TopologyByExample.Forcing"):
        return 0.8 + lines * 0.0038
    if mod.startswith("TopologyByExample.Cardinals"):
        return 1.0 + lines * 0.0073
    if mod.startswith("TopologyByExample.Slices.FiniteT0"):
        return 2.0 + lines * 0.0048
    if mod.startswith("TopologyByExample.OpenProblems.FrontierMined"):
        return 1.2 + lines * 0.0012
    if mod.startswith("TopologyByExample.OpenProblems.Resolved"):
        return 0.8 + lines * 0.0061
    if mod.startswith("TopologyByExample.ForbiddenTriples"):
        return 1.4 + lines * 0.0012
    if mod.startswith("TopologyByExample.Theorems.PolishSpaces"):
        return 1.0 + lines * 0.0105
    if mod.startswith("TopologyByExample.Theorems.Consolidated"):
        return 1.0 + lines * 0.0078
    if mod.startswith("TopologyByExample.Theorems"):
        return 0.75 + lines * 0.0056
    if mod.startswith("TopologyByExample.Spaces"):
        return 1.0 + lines * 0.0050
    return 0.9 + lines * 0.0042


def _topo_order(nodes: set[str], deps: dict[str, set[str]]) -> list[str]:
    """Return a deterministic topological order (dependencies before dependents)."""
    indeg = {u: sum(1 for v in deps[u] if v in nodes) for u in nodes}
    rdeps_local: dict[str, list[str]] = defaultdict(list)
    for u in nodes:
        for v in deps[u]:
            if v in nodes:
                rdeps_local[v].append(u)
    heap = [u for u in nodes if indeg[u] == 0]
    heapq.heapify(heap)
    order: list[str] = []
    while heap:
        u = heapq.heappop(heap)
        order.append(u)
        for w in rdeps_local[u]:
            indeg[w] -= 1
            if indeg[w] == 0:
                heapq.heappush(heap, w)
    return order


def _closure(
    seeds: set[str], deps: dict[str, set[str]], universe: set[str] | None = None
) -> set[str]:
    res: set[str] = set()
    st = list(seeds)
    while st:
        u = st.pop()
        if u in res:
            continue
        if universe is not None and u not in universe:
            continue
        res.add(u)
        for v in deps[u]:
            st.append(v)
    return res


def _sim_4cpu(
    nodes: set[str], deps: dict[str, set[str]], cpu: dict[str, float]
) -> tuple[float, float, float]:
    """Simulate exact 4-CPU critical-path list scheduling on ``nodes``.

    Returns ``(total_cpu, critical_path, est_wall_4cpu)``.
    """
    if not nodes:
        return 0.0, 0.0, 0.0
    tot = sum(cpu[m] for m in nodes)
    rdeps_l: dict[str, list[str]] = defaultdict(list)
    indeg: dict[str, int] = {m: 0 for m in nodes}
    for u in nodes:
        for v in deps[u]:
            if v in nodes:
                rdeps_l[v].append(u)
                indeg[u] += 1
    outdeg = {u: len(rdeps_l[u]) for u in nodes}
    rcp: dict[str, float] = {}
    q = [u for u in nodes if outdeg[u] == 0]
    while q:
        u = q.pop()
        rcp[u] = cpu[u] + max((rcp[w] for w in rdeps_l[u]), default=0.0)
        for v in deps[u]:
            if v in nodes:
                outdeg[v] -= 1
                if outdeg[v] == 0:
                    q.append(v)
    mcp = max(rcp.values())
    ready = [(-rcp[u], u) for u in nodes if indeg[u] == 0]
    heapq.heapify(ready)
    running: list[tuple[float, str]] = []
    now = 0.0
    while ready or running:
        while len(running) < 4 and ready:
            _, u = heapq.heappop(ready)
            heapq.heappush(running, (now + cpu[u], u))
        if running:
            now, u = heapq.heappop(running)
            for w in rdeps_l[u]:
                indeg[w] -= 1
                if indeg[w] == 0:
                    heapq.heappush(ready, (-rcp[w], w))
    return tot, mcp, now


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
    alpha: float = 5.0,
    refine_steps: int = 20,
) -> tuple[list[tuple[list[str], set[str]]], float]:
    """Pack ``wave_set`` into ``<= k`` balanced, overlap-aware shards.

    Uses farthest-point seeding, overlap-biased assignment against a soft target
    cap, and local-search sink moves minimizing simulated 4-CPU wall time.
    """
    if not wave_set or k <= 0:
        return [], 0.0

    sinks = sorted(u for u in wave_set if not (rdeps[u] & wave_set))
    cones = {u: _closure({u}, deps, wave_set) for u in sinks}
    ccpu = {u: sum(cpu[x] for x in cones[u]) for u in sinks}
    uniq_cpu = sum(cpu[x] for x in wave_set)
    num_shards = min(k, len(sinks))
    target = (uniq_cpu / num_shards) * 1.12

    # 1. Farthest-point seeding: pick sinks with largest marginal new CPU.
    seeds: list[str] = []
    covered: set[str] = set()
    remaining = sorted(sinks, key=lambda u: (-ccpu[u], u))
    for i in range(num_shards):
        if i == 0:
            best_u = remaining[0]
        else:
            cands = remaining[:80]
            best_u = max(
                cands,
                key=lambda u: (sum(cpu[x] for x in (cones[u] - covered)), u),
            )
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
            sc = over * 6.0 + new_cpu * 0.4 + add_cpu * alpha
            if sc < best_sc:
                best_sc = sc
                best_i = i
        shard_sinks[best_i].append(u)
        shard_nodes[best_i] |= cu
        shard_cpu[best_i] = sum(cpu[x] for x in shard_nodes[best_i])

    # 3. Local-search refinement minimizing actual simulated 4-CPU wall time.
    times = [_sim_4cpu(shard_nodes[i], deps, cpu)[2] for i in range(num_shards)]
    for _ in range(refine_steps):
        hi = max(range(num_shards), key=lambda i: times[i])
        if len(shard_sinks[hi]) <= 1:
            break
        cur_max = times[hi]
        cands = sorted(range(num_shards), key=lambda j: times[j])[:6]
        best_move = None
        for u in list(shard_sinks[hi]):
            nhc: set[str] = set()
            for v in shard_sinks[hi]:
                if v != u:
                    nhc |= cones[v]
            if len(nhc) == len(shard_nodes[hi]):
                continue
            nht = _sim_4cpu(nhc, deps, cpu)[2]
            if nht >= cur_max - 1.0:
                continue
            for j in cands:
                if j == hi:
                    continue
                njc = shard_nodes[j] | cones[u]
                njt = _sim_4cpu(njc, deps, cpu)[2]
                new_pair = max(nht, njt)
                if new_pair < cur_max - 1.0 and (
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
    *,
    assign_lint: bool = True,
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
        if assign_lint:
            s["lint_modules"] = [m for m in ups if m.startswith("TopologyByExample.")]
        else:
            s["lint_modules"] = []
        s["lint_count"] = len(s["lint_modules"])

    return owned


def _split_lint_shards(
    wave_prefix: str,
    mods: list[str],
    count: int,
    cpu: dict[str, float],
) -> list[dict]:
    """Partition ``TopologyByExample.*`` modules across ``count`` balanced lint-only jobs."""
    tbe_mods = sorted(
        (m for m in mods if m.startswith("TopologyByExample.")),
        key=lambda m: (-cpu[m], m),
    )
    if not tbe_mods or count <= 0:
        return []
    k = min(count, len(tbe_mods))
    buckets: list[list[str]] = [[] for _ in range(k)]
    loads: list[float] = [0.0] * k
    for m in tbe_mods:
        i = min(range(k), key=lambda idx: (loads[idx], idx))
        buckets[i].append(m)
        loads[i] += cpu[m]
    out: list[dict] = []
    for i, b in enumerate(buckets):
        if b:
            b.sort()
            out.append({
                "id": f"{wave_prefix}-lint-{i:02d}",
                "wave": f"{wave_prefix}_lint",
                "lint_modules": b,
                "lint_count": len(b),
                "est_cpu_s": round(loads[i], 1),
            })
    return out


def compute_plan(
    lean_dir: Path,
    *,
    w0_shards: int = 18,
    w1_shards: int = 17,
    w2_shards: int = 18,
    w0_lint_shards: int = 1,
    w1_lint_shards: int = 1,
) -> dict:
    """Compute a complete, verified 3-wave shard plan for ``lean_dir``."""
    mod_to_path, root_globs = _discover_modules(lean_dir)
    all_mods, deps, rdeps, lines_map = _build_graph(mod_to_path, root_globs)
    cpu = {m: _estimate_cpu(m, lines_map[m]) for m in all_mods}

    # 1. Silos (independent heavy sub-libraries running from t=0).
    hs_mods = _closure(
        {m for m in all_mods if m.startswith(("HSFormal", "TauCeti"))}, deps
    )
    vaught_mods = _closure(
        {
            m
            for m in all_mods
            if m.startswith(("VaughtConjecture", "Palomar", "InfinitaryLogic", "OAI"))
        },
        deps,
    )
    silo_specs = [
        ("silo-hs", hs_mods),
        ("silo-vaught", vaught_mods),
    ]
    silo_all = hs_mods | vaught_mods

    # 2. Merge set: root/leaf aggregators + any module that depends on silos
    #    (only 4 tiny External* bridge files), plus upward closure.
    merge_seeds = {
        m
        for m in all_mods
        if m in MERGE_SEED_EXACT
        or m.startswith("TopologyByExample.StudyCertificates.")
    }
    for m in all_mods - silo_all:
        if deps[m] & silo_all:
            merge_seeds.add(m)

    merge_set: set[str] = set()
    st = list(merge_seeds)
    while st:
        u = st.pop()
        if u in merge_set:
            continue
        merge_set.add(u)
        for w in rdeps[u]:
            if w not in silo_all:
                st.append(w)

    main_pool = all_mods - silo_all - merge_set

    # 3. Compute fcp, rcp, descendants, and cone CPU on main_pool.
    order = _topo_order(main_pool, deps)
    fcp: dict[str, float] = {}
    for u in order:
        fcp[u] = cpu[u] + max((fcp[v] for v in deps[u] if v in main_pool), default=0.0)
    rcp: dict[str, float] = {}
    desc: dict[str, set[str]] = {}
    for u in reversed(order):
        rcp[u] = cpu[u] + max((rcp[w] for w in rdeps[u] if w in main_pool), default=0.0)
        d: set[str] = set()
        for w in rdeps[u]:
            if w in main_pool:
                d.add(w)
                d |= desc[w]
        desc[u] = d

    _, c0_cpu = _cone_cpu_in(main_pool, order, deps, cpu)
    max_cp = max(fcp.values(), default=0.0)

    # 4. Auto-tune 3-wave (W0, W1, W2) slicing on a compact candidate grid.
    #    For tiny synthetic graphs, place everything in W0 cleanly.
    if len(main_pool) <= 30 or max_cp <= 20.0:
        w0_set = set(main_pool)
        w1_set: set[str] = set()
        w2_set: set[str] = set()
        w0_packed, w0_wall = _pack_wave_balanced(w0_set, w0_shards, deps, rdeps, cpu, refine_steps=5)
        w1_packed, w1_wall = [], 0.0
        w2_packed, w2_wall = [], 0.0
        chosen_params = {"mode": "small"}
    else:
        f0 = max_cp * 0.36
        f1 = max_cp * 0.68
        r0 = max_cp * 0.56
        r1 = max_cp * 0.32
        grid = [
            (260.0, 60, 320.0, 8),
            (300.0, 60, 380.0, 6),
            (340.0, 50, 420.0, 6),
            (280.0, 80, 360.0, 12),
            (360.0, 40, 440.0, 4),
        ]
        best_total = float("inf")
        best_cfg = None
        for c0, d0, c1, d1 in grid:
            w0_cand = _closure(
                {
                    u
                    for u in main_pool
                    if fcp[u] <= f0
                    and ((c0_cpu[u] <= c0 and len(desc[u]) >= d0) or rcp[u] >= r0)
                },
                deps,
                main_pool,
            )
            rem1 = main_pool - w0_cand
            _, c1_cpu = _cone_cpu_in(rem1, order, deps, cpu)
            w1_cand = _closure(
                {
                    u
                    for u in rem1
                    if fcp[u] <= f1
                    and ((c1_cpu[u] <= c1 and len(desc[u]) >= d1) or rcp[u] >= r1)
                },
                deps,
                rem1,
            )
            w2_cand = rem1 - w1_cand
            p0, t0 = _pack_wave_balanced(w0_cand, w0_shards, deps, rdeps, cpu, refine_steps=15)
            p1, t1 = _pack_wave_balanced(w1_cand, w1_shards, deps, rdeps, cpu, refine_steps=15)
            p2, t2 = _pack_wave_balanced(w2_cand, w2_shards, deps, rdeps, cpu, refine_steps=15)
            score = (t0 + 36.0) + (t1 + 44.0) + (t2 + 44.0)
            if score < best_total:
                best_total = score
                best_cfg = (
                    {"c0": c0, "d0": d0, "c1": c1, "d1": d1},
                    w0_cand,
                    w1_cand,
                    w2_cand,
                    p0,
                    t0,
                    p1,
                    t1,
                    p2,
                    t2,
                )
        assert best_cfg is not None
        chosen_params, w0_set, w1_set, w2_set, w0_packed, w0_wall, w1_packed, w1_wall, w2_packed, w2_wall = best_cfg

    def _mk_shard(sid: str, wave: str, targets: list[str], nodes: set[str]) -> dict:
        tot, mcp, w4 = _sim_4cpu(nodes, deps, cpu)
        return {
            "id": sid,
            "wave": wave,
            "targets": targets,
            "build_count": len(nodes),
            "est_cpu_s": round(tot, 1),
            "est_cp_s": round(mcp, 1),
            "est_wall_s": round(w4, 1),
            "_nodes": nodes,
        }

    silo_records: list[dict] = []
    for sid, smods in silo_specs:
        if not smods:
            continue
        sinks = sorted(m for m in smods if not (rdeps[m] & smods))
        silo_records.append(_mk_shard(sid, "silos", sinks, set(smods)))

    w0_records = [
        _mk_shard(f"w0-{i:02d}", "w0", targs, nodes)
        for i, (targs, nodes) in enumerate(w0_packed)
    ]
    w1_records = [
        _mk_shard(f"w1-{i:02d}", "w1", targs, nodes)
        for i, (targs, nodes) in enumerate(w1_packed)
    ]
    w2_records = [
        _mk_shard(f"w2-{i:02d}", "w2", targs, nodes)
        for i, (targs, nodes) in enumerate(w2_packed)
    ]

    # Assign disjoint upload ownership in wave order.
    # Intermediate waves (w0, w1) defer linting to parallel w0_lint/w1_lint jobs.
    owned: set[str] = set()
    owned = _assign_disjoint_owners(silo_records, owned, cpu, assign_lint=True)
    owned = _assign_disjoint_owners(w0_records, owned, cpu, assign_lint=False)
    owned = _assign_disjoint_owners(w1_records, owned, cpu, assign_lint=False)
    owned = _assign_disjoint_owners(w2_records, owned, cpu, assign_lint=True)

    w0_uploaded = [m for s in w0_records for m in s["upload_modules"]]
    w1_uploaded = [m for s in w1_records for m in s["upload_modules"]]
    w0_lint_records = _split_lint_shards("w0", w0_uploaded, w0_lint_shards, cpu)
    w1_lint_records = _split_lint_shards("w1", w1_uploaded, w1_lint_shards, cpu)

    merge_mods = sorted(all_mods - owned)
    merge_lint = [m for m in merge_mods if m.startswith("TopologyByExample.")]
    m_tot, m_cp, m_wall = _sim_4cpu(set(merge_mods), deps, cpu)

    all_shards = silo_records + w0_records + w1_records + w2_records
    for s in all_shards:
        del s["_nodes"]

    all_lint_shards = w0_lint_records + w1_lint_records

    plan = {
        "total_modules": len(all_mods),
        "chosen_params": chosen_params,
        "summary": {
            "silos_count": len(silo_records),
            "silos_max_wall_s": max((s["est_wall_s"] for s in silo_records), default=0.0),
            "w0_count": len(w0_records),
            "w0_max_wall_s": max((s["est_wall_s"] for s in w0_records), default=0.0),
            "w1_count": len(w1_records),
            "w1_max_wall_s": max((s["est_wall_s"] for s in w1_records), default=0.0),
            "w2_count": len(w2_records),
            "w2_max_wall_s": max((s["est_wall_s"] for s in w2_records), default=0.0),
            "w0_lint_count": len(w0_lint_records),
            "w1_lint_count": len(w1_lint_records),
            "merge_count": len(merge_mods),
            "merge_est_wall_s": round(m_wall, 1),
        },
        "waves": {
            "silos": [s["id"] for s in silo_records],
            "w0": [s["id"] for s in w0_records],
            "w1": [s["id"] for s in w1_records],
            "w2": [s["id"] for s in w2_records],
            "w0_lint": [s["id"] for s in w0_lint_records],
            "w1_lint": [s["id"] for s in w1_lint_records],
        },
        "shards": {s["id"]: s for s in all_shards},
        "lint_shards": {s["id"]: s for s in all_lint_shards},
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
    """Assert partition completeness, disjointness, lint coverage, and wave order."""
    seen: dict[str, str] = {}
    wave_mods: dict[str, set[str]] = defaultdict(set)

    for sid, s in plan["shards"].items():
        w = s["wave"]
        for m in s["upload_modules"]:
            if m in seen:
                raise AssertionError(f"Module {m} owned by both {seen[m]} and {sid}")
            seen[m] = sid
            wave_mods[w].add(m)

    for m in plan["merge"]["modules"]:
        if m in seen:
            raise AssertionError(f"Module {m} owned by both {seen[m]} and merge")
        seen[m] = "merge"
        wave_mods["merge"].add(m)

    missing = all_mods - set(seen)
    extra = set(seen) - all_mods
    if missing or extra:
        raise AssertionError(
            f"Partition mismatch: {len(missing)} missing, {len(extra)} extra"
        )

    # Verify strict topological wave closure.
    for m in wave_mods["silos"]:
        bad = deps[m] - wave_mods["silos"]
        if bad:
            raise AssertionError(f"Silo module {m} depends outside silos: {sorted(bad)[:5]}")

    for m in wave_mods["w0"]:
        bad = deps[m] - wave_mods["w0"]
        if bad:
            raise AssertionError(f"W0 module {m} depends outside W0: {sorted(bad)[:5]}")

    w01 = wave_mods["w0"] | wave_mods["w1"]
    for m in wave_mods["w1"]:
        bad = deps[m] - w01
        if bad:
            raise AssertionError(f"W1 module {m} depends outside W0|W1: {sorted(bad)[:5]}")

    w012 = w01 | wave_mods["w2"]
    for m in wave_mods["w2"]:
        bad = deps[m] - w012
        if bad:
            raise AssertionError(f"W2 module {m} depends outside W0|W1|W2: {sorted(bad)[:5]}")

    # Verify every TopologyByExample module is linted exactly once.
    lint_seen: dict[str, str] = {}
    for sid, s in plan["shards"].items():
        for m in s["lint_modules"]:
            if m in lint_seen:
                raise AssertionError(f"Module {m} linted by both {lint_seen[m]} and {sid}")
            lint_seen[m] = sid
    for sid, s in plan["lint_shards"].items():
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


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    sub = ap.add_subparsers(dest="cmd", required=True)

    p_plan = sub.add_parser("plan", help="Compute 3-wave shard plan JSON from lean/")
    p_plan.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_plan.add_argument("--out", type=Path, required=True)
    p_plan.add_argument("--github-output", type=Path, default=None)
    p_plan.add_argument("--w0", type=int, default=18)
    p_plan.add_argument("--w1", type=int, default=17)
    p_plan.add_argument("--w2", type=int, default=18)
    p_plan.add_argument("--w0-lint", type=int, default=1)
    p_plan.add_argument("--w1-lint", type=int, default=1)

    p_targ = sub.add_parser("targets", help="Print Lake build targets for a shard")
    p_targ.add_argument("--plan", type=Path, required=True)
    p_targ.add_argument("--shard", required=True)

    p_lint = sub.add_parser(
        "lint-targets", help="Print owned lint modules for a shard, lint shard, or 'merge'"
    )
    p_lint.add_argument("--plan", type=Path, required=True)
    p_lint.add_argument("--shard", required=True)

    p_pack = sub.add_parser("pack", help="Pack a shard's owned build outputs into .tar.zst")
    p_pack.add_argument("--plan", type=Path, required=True)
    p_pack.add_argument("--shard", required=True)
    p_pack.add_argument("--build-dir", type=Path, default=Path("lean/.lake/build"))
    p_pack.add_argument("--out", type=Path, required=True)

    args = ap.parse_args(argv)

    if args.cmd == "plan":
        plan = compute_plan(
            args.lean_dir,
            w0_shards=args.w0,
            w1_shards=args.w1,
            w2_shards=args.w2,
            w0_lint_shards=args.w0_lint,
            w1_lint_shards=args.w1_lint,
        )
        args.out.parent.mkdir(parents=True, exist_ok=True)
        args.out.write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
        s = plan["summary"]
        print(
            f"Planned {plan['total_modules']} modules ({plan['chosen_params']}): "
            f"silos={s['silos_count']} (max {s['silos_max_wall_s']}s), "
            f"w0={s['w0_count']} (max {s['w0_max_wall_s']}s), "
            f"w1={s['w1_count']} (max {s['w1_max_wall_s']}s), "
            f"w2={s['w2_count']} (max {s['w2_max_wall_s']}s), "
            f"w0_lint={s['w0_lint_count']}, w1_lint={s['w1_lint_count']}, "
            f"merge={s['merge_count']} ({s['merge_est_wall_s']}s)"
        )
        if args.github_output is not None:
            with args.github_output.open("a", encoding="utf-8") as f:
                for wave_name in ("silos", "w0", "w1", "w2", "w0_lint", "w1_lint"):
                    f.write(f"{wave_name}_matrix={json.dumps(plan['waves'][wave_name])}\n")
        return 0

    if args.cmd == "targets":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        print(" ".join(plan["shards"][args.shard]["targets"]))
        return 0

    if args.cmd == "lint-targets":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        if args.shard == "merge":
            mods = plan["merge"]["lint_modules"]
        elif args.shard in plan.get("lint_shards", {}):
            mods = plan["lint_shards"][args.shard]["lint_modules"]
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

    return 2


if __name__ == "__main__":
    raise SystemExit(main())
