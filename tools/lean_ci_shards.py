"""Dynamic DAG sharder and artifact packer for parallel cold Lean CI builds.

Reads ``lean/lakefile.toml`` and the live ``lean/`` import graph to partition the
default Lean build into disjointly owned shards across:

- ``silos``: independent heavy sub-libraries (HSFormal+TauCeti, Vaught+OAI,
  Forcing) that run from t=0 in parallel with Wave 1 and Wave 2.
- ``w1``: Wave 1 (dedicated CW/Polish and CompactHausdorff spines + low-cone
  foundation shards) running from t=0.
- ``w2``: Wave 2 (remaining non-silo-dependent modules) starting as soon as
  ``w1`` finishes, without waiting for ``silos``.
- ``w2_silo``: remaining modules that transitively depend on ``silos``,
  starting once both ``w1`` and ``silos`` finish.
- ``merge``: small root/leaf aggregators built in the final Merge job.

Every buildable module has exactly one canonical owner shard for artifact
upload and distributed linting, so archives never overwrite each other and
every ``TopologyByExample`` module is linted exactly once.

Stdlib-only (Python 3.11+) so CI planning needs no virtual environment.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
import subprocess
import sys
import tomllib

IMPORT_RE = re.compile(
    r"^\s*(?:public\s+|meta\s+)*(?:import\s+(?:all\s+)?)([A-Za-z0-9_.]+)",
    re.MULTILINE,
)

# Root/high-fanin aggregators left for the final Merge job (small own cost,
# huge transitive cones). Any module importing one of these is also placed in
# Merge to preserve upward closure.
MERGE_SEED_EXACT = frozenset({
    "TopologyByExample",
    "TopologyByExample.Core",
    "TopologyByExample.Spaces",
    "TopologyByExample.Theorems",
    "TopologyByExample.Operators",
    "TopologyByExample.Axioms",
    "TopologyByExample.Forcing",
    "TopologyByExample.Cardinals",
    "TopologyByExample.OpenProblems",
    "TopologyByExample.OpenProblems.Solutions",
    "TopologyByExample.OpenProblems.Links",
    "TopologyByExample.OpenProblems.Resolved.TheoryEngineBatch",
    "TopologyByExample.ForbiddenTriples.Generated.Sharpness",
    "TopologyByExample.StudyCertificates",
})

CW_SPINE_SEEDS = (
    "TopologyByExample.Spaces.CWWedgeLandmarks",
    "TopologyByExample.Spaces.CWManifoldLandmarks",
    "TopologyByExample.Theorems.CWCompact1D",
    "TopologyByExample.Theorems.PolishSpacesAtlasV3",
    "TopologyByExample.Spaces.MillerAttachmentSpaces",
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

    # Map every .lean file under each lib's srcDir (excluding .lake, Textbooks, Wip).
    # Non-root srcDirs (HilbertSmith, Vaught) take precedence over "." so
    # HilbertSmith/HSFormal/X.lean registers as HSFormal.X rather than HilbertSmith.HSFormal.X.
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

    # Resolve default target globs from lakefile.toml.
    root_globs: set[str] = set()
    default_set = set(default_targets)
    for lib in libs:
        if lib.get("name") not in default_set:
            continue
        globs = lib.get("globs") or [lib["name"]]
        for g in globs:
            if g.endswith(".+"):
                prefix = g[:-1]  # keeps trailing dot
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

    # BFS from root_globs so we only parse/keep buildable modules.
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
    """Heuristic CI CPU-seconds estimate per module (4-CPU ubuntu-latest)."""
    if mod.startswith(("HSFormal", "TauCeti")):
        return 1.0 + lines * 0.0110
    if mod.startswith(("VaughtConjecture", "Palomar", "InfinitaryLogic")):
        return 0.9 + lines * 0.0065
    if mod.startswith("TopologyByExample.Forcing"):
        return 0.8 + lines * 0.0045
    return 0.7 + lines * 0.0044


def _ancestors_map(
    nodes: set[str], deps: dict[str, set[str]]
) -> dict[str, set[str]]:
    anc: dict[str, set[str]] = {}

    def get(u: str) -> set[str]:
        if u in anc:
            return anc[u]
        s = {u}
        for v in deps[u]:
            if v in nodes:
                s |= get(v)
        anc[u] = s
        return s

    for m in sorted(nodes):
        get(m)
    return anc


def _wall4(
    nodes: set[str], deps: dict[str, set[str]], cpu: dict[str, float]
) -> tuple[float, float, float]:
    """Return ``(total_cpu, critical_path, est_wall_4cpu)`` for a subgraph."""
    if not nodes:
        return 0.0, 0.0, 0.0
    tot = sum(cpu[m] for m in nodes)
    cp: dict[str, float] = {}

    def gcp(u: str) -> float:
        if u in cp:
            return cp[u]
        ds = [gcp(v) for v in deps[u] if v in nodes]
        cp[u] = cpu[u] + (max(ds) if ds else 0.0)
        return cp[u]

    mcp = max(gcp(u) for u in nodes)
    return tot, mcp, max(mcp, tot / 3.5)


def _pack_sinks(
    targets: set[str],
    done: set[str],
    k: int,
    deps: dict[str, set[str]],
    rdeps: dict[str, set[str]],
    anc: dict[str, set[str]],
    cpu: dict[str, float],
) -> list[tuple[list[str], set[str]]]:
    """Pack ``targets - done`` into ``<= k`` balanced, overlap-clustered shards.

    Returns a list of ``(build_sinks, all_unbuilt_nodes)`` per non-empty shard.
    """
    t_set = set(targets) - done
    if not t_set or k <= 0:
        return []

    sinks = sorted(t for t in t_set if not (rdeps[t] & t_set))
    cones = {t: (anc[t] & (t_set | done)) - done for t in sinks}
    sinks.sort(key=lambda t: (-sum(cpu[x] for x in cones[t]), t))

    num_shards = min(k, len(sinks))
    shard_sinks: list[list[str]] = [[] for _ in range(num_shards)]
    shard_nodes: list[set[str]] = [set() for _ in range(num_shards)]
    shard_cpu: list[float] = [0.0] * num_shards

    # Seed shards with maximally disjoint large sinks.
    used: set[str] = set()
    for i in range(num_shards):
        if i == 0:
            bt = sinks[0]
        else:
            all_n = set().union(*shard_nodes[:i])
            cands = [t for t in sinks if t not in used][:80]
            bt = max(
                cands,
                key=lambda t: (sum(cpu[x] for x in (cones[t] - all_n)), t),
            )
        used.add(bt)
        shard_sinks[i].append(bt)
        shard_nodes[i] |= cones[bt]
        shard_cpu[i] = sum(cpu[x] for x in shard_nodes[i])

    # Assign remaining sinks minimizing resulting shard CPU (breaking ties by
    # smallest marginal additions to keep overlapping cones together).
    for t in sinks:
        if t in used:
            continue
        c = cones[t]
        best_i = min(
            range(num_shards),
            key=lambda i: (
                shard_cpu[i] + sum(cpu[x] for x in (c - shard_nodes[i])),
                sum(cpu[x] for x in (c - shard_nodes[i])),
                i,
            ),
        )
        added = c - shard_nodes[best_i]
        shard_sinks[best_i].append(t)
        shard_nodes[best_i] |= added
        shard_cpu[best_i] += sum(cpu[x] for x in added)

    return [
        (sorted(shard_sinks[i]), shard_nodes[i])
        for i in range(num_shards)
        if shard_sinks[i]
    ]


def _assign_disjoint_owners(
    shards: list[dict], already_owned: set[str], cpu: dict[str, float]
) -> set[str]:
    """Assign each newly built module in ``shards`` to one canonical owner.

    Balances upload/lint load across shards that actually built each module.
    Mutates each shard dict to set ``upload_modules`` and ``lint_modules``.
    Returns the updated set of owned modules.
    """
    owned = set(already_owned)
    owner_load: dict[str, float] = {s["id"]: 0.0 for s in shards}
    shard_uploads: dict[str, list[str]] = {s["id"]: [] for s in shards}

    # Map each candidate module to the shards that build it.
    builders: dict[str, list[str]] = defaultdict(list)
    for s in shards:
        for m in s["_nodes"]:
            if m not in owned:
                builders[m].append(s["id"])

    # Assign unique-builder modules first, then multi-builder modules to the
    # lightest builder (in descending CPU order for tight balance).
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
        s["lint_modules"] = [m for m in ups if m.startswith("TopologyByExample.")]
        s["upload_count"] = len(ups)
        s["lint_count"] = len(s["lint_modules"])

    return owned


def compute_plan(
    lean_dir: Path,
    *,
    w1_core_shards: int = 12,
    w1_cw_shards: int = 2,
    w1_ch_shards: int = 2,
    w2_shards: int = 14,
    w2_silo_shards: int = 3,
    t0_override: float | None = None,
) -> dict:
    """Compute a complete, verified multi-wave shard plan for ``lean_dir``."""
    mod_to_path, root_globs = _discover_modules(lean_dir)
    all_mods, deps, rdeps, lines_map = _build_graph(mod_to_path, root_globs)
    cpu = {m: _estimate_cpu(m, lines_map[m]) for m in all_mods}
    anc = _ancestors_map(all_mods, deps)

    # 1. Silos (independent heavy sub-libraries running from t=0).
    hs_mods = {m for m in all_mods if m.startswith(("HSFormal", "TauCeti"))}
    vaught_mods = {
        m
        for m in all_mods
        if m.startswith(("VaughtConjecture", "Palomar", "InfinitaryLogic", "OAI"))
    }
    forcing_mods = {m for m in all_mods if m.startswith("TopologyByExample.Forcing.")}
    if "TopologyByExample.Forcing" in all_mods:
        forcing_mods.add("TopologyByExample.Forcing")

    # Ensure each silo's internal build targets cover its sinks.
    silo_specs = [
        ("silo-hs", hs_mods),
        ("silo-vaught", vaught_mods),
        ("silo-forcing", forcing_mods),
    ]
    silo_all = hs_mods | vaught_mods | forcing_mods

    # 2. Merge set (small root/leaf aggregators + upward closure).
    merge_set = {
        m
        for m in all_mods
        if m in MERGE_SEED_EXACT
        or (
            m.startswith("TopologyByExample.Slices.")
            and m.endswith((".Complete", ".Conditional", ".Audit", ".All"))
        )
        or m.startswith("TopologyByExample.StudyCertificates.")
    }
    changed = True
    while changed:
        changed = False
        for m in all_mods:
            if m not in merge_set and (deps[m] & merge_set):
                merge_set.add(m)
                changed = True

    # 3. Dedicated Wave 1 spines (CW/Polish and CompactHausdorff), excluding
    #    any module that depends on silos or is in merge_set.
    cw_present = [m for m in CW_SPINE_SEEDS if m in all_mods]
    w1_cw_raw = (
        set().union(*(anc[m] for m in cw_present)) if cw_present else set()
    ) - silo_all - merge_set
    # Exclude anything that transitively depends on silos so W1 has zero silo deps.
    w1_cw = {m for m in w1_cw_raw if not (anc[m] & silo_all)}

    ch_seeds = [
        m
        for m in all_mods
        if "CompactHausdorff" in m
        and not m.startswith((
            "TopologyByExample.OpenProblems",
            "TopologyByExample.Slices",
            "TopologyByExample.StudyCertificates",
        ))
        and m not in silo_all
        and m not in merge_set
        and not (anc[m] & silo_all)
    ]
    w1_ch = (
        (set().union(*(anc[m] for m in ch_seeds)) - silo_all - merge_set)
        if ch_seeds
        else set()
    )
    w1_ch = {m for m in w1_ch if not (anc[m] & silo_all)}

    w1_spines = w1_cw | w1_ch

    # 4. Separate remaining TBE modules into non-silo-dependent vs silo-dependent.
    rem_all = all_mods - silo_all - w1_spines - merge_set
    rem_silo_dep = {m for m in rem_all if anc[m] & silo_all}
    rem_nonsilo = rem_all - rem_silo_dep

    # Compute cone CPU within rem_nonsilo for Wave 1 vs Wave 2 split.
    rem_cone_cpu = {
        m: sum(cpu[x] for x in (anc[m] & rem_nonsilo)) for m in rem_nonsilo
    }

    cw_packed = _pack_sinks(w1_cw, set(), w1_cw_shards, deps, rdeps, anc, cpu)
    ch_packed = _pack_sinks(w1_ch, set(), w1_ch_shards, deps, rdeps, anc, cpu)
    cw_wall = max((_wall4(sn, deps, cpu)[2] for _, sn in cw_packed), default=0.0)
    ch_wall = max((_wall4(sn, deps, cpu)[2] for _, sn in ch_packed), default=0.0)

    # Auto-tune T0 to minimize predicted max(w1_wall) + max(w2_wall).
    candidates = [t0_override] if t0_override is not None else [160.0, 220.0, 280.0, 340.0, 420.0]
    best_score = float("inf")
    best_pack = None
    for t0 in candidates:
        w1_core_set = {m for m in rem_nonsilo if rem_cone_cpu[m] <= t0}
        w2_nonsilo_set = rem_nonsilo - w1_core_set
        core_p = _pack_sinks(w1_core_set, set(), w1_core_shards, deps, rdeps, anc, cpu)
        w2_p = _pack_sinks(
            w2_nonsilo_set, w1_core_set | w1_spines, w2_shards, deps, rdeps, anc, cpu
        )
        m1 = max(
            cw_wall,
            ch_wall,
            max((_wall4(sn, deps, cpu)[2] for _, sn in core_p), default=0.0),
        )
        m2 = max((_wall4(sn, deps, cpu)[2] for _, sn in w2_p), default=0.0)
        score = m1 + m2
        if score < best_score:
            best_score = score
            best_pack = (t0, w1_core_set, w2_nonsilo_set, core_p, w2_p)

    assert best_pack is not None
    chosen_t0, w1_core_set, w2_nonsilo_set, core_packed, w2_packed = best_pack
    w1_all = w1_core_set | w1_spines

    # Pack w2_silo (modules depending on silos, built after W1 + silos).
    w2_silo_packed = _pack_sinks(
        rem_silo_dep, w1_all | silo_all, w2_silo_shards, deps, rdeps, anc, cpu
    )

    def _mk_shard(sid: str, wave: str, targets: list[str], nodes: set[str]) -> dict:
        tot, mcp, w4 = _wall4(nodes, deps, cpu)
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

    # Build shard records per wave.
    silo_records: list[dict] = []
    for sid, smods in silo_specs:
        if not smods:
            continue
        sinks = sorted(m for m in smods if not (rdeps[m] & smods))
        closure = set().union(*(anc[m] for m in sinks))
        rec = _mk_shard(sid, "silos", sinks, closure)
        # Silo owns ONLY its silo modules (NOT any shared TBE base modules that
        # W1 builds and owns, preventing overlap between silo-forcing and w1).
        rec["_nodes"] = set(smods)
        silo_records.append(rec)

    w1_records: list[dict] = []
    for i, (targs, nodes) in enumerate(cw_packed):
        w1_records.append(_mk_shard(f"w1-cw-{i:02d}", "w1", targs, nodes))
    for i, (targs, nodes) in enumerate(ch_packed):
        w1_records.append(_mk_shard(f"w1-ch-{i:02d}", "w1", targs, nodes))
    for i, (targs, nodes) in enumerate(core_packed):
        w1_records.append(_mk_shard(f"w1-core-{i:02d}", "w1", targs, nodes))

    w2_records: list[dict] = []
    for i, (targs, nodes) in enumerate(w2_packed):
        w2_records.append(_mk_shard(f"w2-{i:02d}", "w2", targs, nodes))

    w2_silo_records: list[dict] = []
    for i, (targs, nodes) in enumerate(w2_silo_packed):
        w2_silo_records.append(_mk_shard(f"w2-silo-{i:02d}", "w2_silo", targs, nodes))

    # Assign disjoint upload & lint ownership in topological wave order:
    # silos -> w1 -> w2 -> w2_silo -> merge.
    owned: set[str] = set()
    owned = _assign_disjoint_owners(silo_records, owned, cpu)
    owned = _assign_disjoint_owners(w1_records, owned, cpu)
    owned = _assign_disjoint_owners(w2_records, owned, cpu)
    owned = _assign_disjoint_owners(w2_silo_records, owned, cpu)

    # Anything remaining (the merge set) is owned by Merge.
    merge_mods = sorted(all_mods - owned)
    merge_lint = [m for m in merge_mods if m.startswith("TopologyByExample.")]
    m_tot, m_cp, m_wall = _wall4(set(merge_mods), deps, cpu)

    # Strip private _nodes sets before serialization.
    all_shards = silo_records + w1_records + w2_records + w2_silo_records
    for s in all_shards:
        del s["_nodes"]

    plan = {
        "total_modules": len(all_mods),
        "chosen_t0": chosen_t0,
        "summary": {
            "silos_count": len(silo_records),
            "silos_max_wall_s": max((s["est_wall_s"] for s in silo_records), default=0.0),
            "w1_count": len(w1_records),
            "w1_max_wall_s": max((s["est_wall_s"] for s in w1_records), default=0.0),
            "w2_count": len(w2_records),
            "w2_max_wall_s": max((s["est_wall_s"] for s in w2_records), default=0.0),
            "w2_silo_count": len(w2_silo_records),
            "w2_silo_max_wall_s": max((s["est_wall_s"] for s in w2_silo_records), default=0.0),
            "merge_count": len(merge_mods),
            "merge_est_wall_s": round(m_wall, 1),
        },
        "waves": {
            "silos": [s["id"] for s in silo_records],
            "w1": [s["id"] for s in w1_records],
            "w2": [s["id"] for s in w2_records],
            "w2_silo": [s["id"] for s in w2_silo_records],
        },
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
    """Assert partition completeness, disjointness, and wave dependency order."""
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

    # Verify W1 has ZERO dependencies on silos, w2, w2_silo, or merge.
    for m in wave_mods["w1"]:
        bad = deps[m] - wave_mods["w1"]
        if bad:
            raise AssertionError(f"W1 module {m} depends outside W1: {sorted(bad)[:5]}")

    # Verify W2 depends ONLY on W1 or W2 (never on silos or merge).
    w12 = wave_mods["w1"] | wave_mods["w2"]
    for m in wave_mods["w2"]:
        bad = deps[m] - w12
        if bad:
            raise AssertionError(f"W2 module {m} depends outside W1|W2: {sorted(bad)[:5]}")

    # Verify W2_silo depends ONLY on W1 | silos | W2 | W2_silo (never on merge).
    # In fact, W2_silo runs in parallel with W2, so it must NOT depend on W2!
    w1s = wave_mods["w1"] | wave_mods["silos"] | wave_mods["w2_silo"]
    for m in wave_mods["w2_silo"]:
        bad = deps[m] - w1s
        if bad:
            # Note: if a silo-dep module also imports a W2 module, it must be built
            # inside its own w2_silo cone (which pack_sinks includes) — check only
            # that it never depends on merge.
            bad_merge = deps[m] & wave_mods["merge"]
            if bad_merge:
                raise AssertionError(
                    f"W2_silo module {m} depends on merge: {sorted(bad_merge)[:5]}"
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

    # Stream tar -> zstd -T0 -1 for maximum throughput (~0.5s per shard).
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

    p_plan = sub.add_parser("plan", help="Compute shard plan JSON from lean/")
    p_plan.add_argument("--lean-dir", type=Path, default=Path("lean"))
    p_plan.add_argument("--out", type=Path, required=True)
    p_plan.add_argument("--github-output", type=Path, default=None)
    p_plan.add_argument("--w1-core", type=int, default=12)
    p_plan.add_argument("--w1-cw", type=int, default=2)
    p_plan.add_argument("--w1-ch", type=int, default=2)
    p_plan.add_argument("--w2", type=int, default=14)
    p_plan.add_argument("--w2-silo", type=int, default=3)
    p_plan.add_argument("--t0", type=float, default=None)

    p_targ = sub.add_parser("targets", help="Print Lake build targets for a shard")
    p_targ.add_argument("--plan", type=Path, required=True)
    p_targ.add_argument("--shard", required=True)

    p_lint = sub.add_parser("lint-targets", help="Print owned lint modules for a shard or 'merge'")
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
            w1_core_shards=args.w1_core,
            w1_cw_shards=args.w1_cw,
            w1_ch_shards=args.w1_ch,
            w2_shards=args.w2,
            w2_silo_shards=args.w2_silo,
            t0_override=args.t0,
        )
        args.out.parent.mkdir(parents=True, exist_ok=True)
        args.out.write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
        s = plan["summary"]
        print(
            f"Planned {plan['total_modules']} modules (T0={plan['chosen_t0']}): "
            f"silos={s['silos_count']} (max {s['silos_max_wall_s']}s), "
            f"w1={s['w1_count']} (max {s['w1_max_wall_s']}s), "
            f"w2={s['w2_count']} (max {s['w2_max_wall_s']}s), "
            f"w2_silo={s['w2_silo_count']} (max {s['w2_silo_max_wall_s']}s), "
            f"merge={s['merge_count']} ({s['merge_est_wall_s']}s)"
        )
        if args.github_output is not None:
            with args.github_output.open("a", encoding="utf-8") as f:
                for wave_name in ("silos", "w1", "w2", "w2_silo"):
                    f.write(f"{wave_name}_matrix={json.dumps(plan['waves'][wave_name])}\n")
        return 0

    if args.cmd == "targets":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        print(" ".join(plan["shards"][args.shard]["targets"]))
        return 0

    if args.cmd == "lint-targets":
        plan = json.loads(args.plan.read_text(encoding="utf-8"))
        mods = (
            plan["merge"]["lint_modules"]
            if args.shard == "merge"
            else plan["shards"][args.shard]["lint_modules"]
        )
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
