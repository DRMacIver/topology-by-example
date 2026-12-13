"""Neighbourhood resolution round for the 32-property finite T₀ witnesses (owner's design).

For every row witness, smallest first, take its one-step reduction candidates under every pass of
`finite_t0_reduce.py` (block, point, beat and weak deletion, cover contraction and deletion,
chain-to-V, cover moves, component swaps, recipe moves), smallest first in the reducer's
shortlex order, at most `--cap` per witness. Resolve each candidate fully: the reducer's
`Evaluator` with no pruning (every consistent row alive), the tier-2 rule modules included, with
the values a move preserves carried from the witness as in the reducer. Record per candidate the
row it realises, or its undecided coordinates and what each check returned. Candidates are
cached by canonical form.

A resolved candidate smaller than the best witness of its row (in the best table as last read,
merged with this round's own finds) is written to `NBHD-improvements.json` (the `witnesses`
format): it reaches `reduced-witnesses.json` only through `finite_t0_reduce.py adopt`, the
normal accept path, which re-evaluates it while the reducer is stopped.

An undecided candidate is then reduced, before anything reaches an agent:

1. *Poset reduction*, with the reducer's passes, keeping a smaller candidate when the same set of
   coordinates is still undecided and the cheap invariants are unchanged (number of components,
   χ, the integral homology of each component, hence the abelianisation of each π₁). This uses
   deterministic count budgets only (`finite_t0_reduce.deterministic_settings`: coset counts,
   Knuth–Bendix rule counts, SAT conflict budgets, the propagation node budget), and a budget on
   the number of tests, so that it is reproducible.
2. *Presentation reduction* of the simplified π₁ presentation of each component of the reduced
   core with an undecided π₁ or asphericity coordinate: drop a relator, delete a letter, delete
   a cancelling-looking adjacent pair, drop a generator (set it to 1). A smaller presentation is
   kept when the same group-level rules leave the same coordinates undecided and the
   abelianisation is unchanged. Here the coordinates are those of the group and of its
   presentation complex P (asphericity of P), decided by the reducer's group analysis and
   small-cancellation rule, and by the three rule modules applied to the presentation.

Distinct reduced cores (canonical form) and presentations (up to cyclic permutation and
inversion of relators and signed permutations of generators) go to `NBHD-cores.json`, with the
undecided coordinates, the checks, the originals they came from and the rows at stake. They are
the input of a later agent round; nothing here launches one. Statistics go to `NBHD-stats.json`.

Usage (from the repository root):

    uv run tools/finite_t0_neighbourhood.py run --jobs 4 [--cap 120] [--max-points N]
    uv run tools/finite_t0_neighbourhood.py stats          # print the tables
    kill -TERM <pid>                                         # stops cleanly; rerun resumes

State: `NBHD-results.jsonl` (one line per evaluated candidate), `NBHD-reductions.jsonl` (one
line per reduced candidate), `NBHD-progress.json` (witnesses done), all under
`work/finite-poset-study/`; the notebook is `NBHD-notebook.md`. Nothing here is certified in
Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
"""

from __future__ import annotations

import argparse
from collections import Counter, defaultdict
import heapq
import itertools
import json
import os
from pathlib import Path
import signal
import sys
import time

sys.path.insert(0, str(Path(__file__).parent))

import finite_t0_reduce as R  # noqa: E402
from finite_poset_search import PROPERTIES, upper_sets  # noqa: E402

W = R.STUDY
RESULTS = W / "NBHD-results.jsonl"
REDUCTIONS = W / "NBHD-reductions.jsonl"
PROGRESS = W / "NBHD-progress.json"
CORES = W / "NBHD-cores.json"
STATS = W / "NBHD-stats.json"
IMPROVEMENTS = W / "NBHD-improvements.json"

GROUP_COORDS = R.PI1_COORDS + (R.ASPH,)
SIZE_BANDS = ((0, 10), (11, 20), (21, 30), (31, 40), (41, 60), (61, 100), (101, 200),
              (201, 500), (501, 10**6))


def band(n: int) -> str:
    for lo, hi in SIZE_BANDS:
        if lo <= n <= hi:
            return f"{lo}-{hi}" if hi < 10**6 else f">{lo - 1}"
    return "?"


# ---------------------------------------------------------------- settings

def resolve_settings() -> R.Settings:
    """Full resolution of the neighbours (wall-clock budgets, as the reducer's evaluation)."""
    return R.Settings(sat_short=1.0, sat_long=10.0, aut_short=2.0, aut_long=10.0,
                      group_seconds=3.0, rule_seconds=3.0, rule_cpu=30.0)


def reduce_settings(**kw) -> R.Settings:
    """Deterministic count budgets for the reduction of undecided candidates."""
    base = dict(sat_conflicts=5_000, rule_tc_limit=5_000, rule_kb_rules=200,
                propagation_nodes=2_000, rule_cpu=120.0)
    base.update(kw)
    return R.deterministic_settings(**base)


# ---------------------------------------------------------------- neighbours of a witness

def neighbours(sp: R.Space, pool: dict, ev: R.Evaluator) -> list[tuple[R.Canon, R.Order, str, object]]:
    """Every one-step candidate of every pass (fresh pass state, run to exhaustion), distinct by
    canonical form, smallest first: (canon, down, move, recipe term or None)."""
    seen: dict[str, tuple] = {}

    def add(down, move, term=None):
        if not down:
            return
        canon = R.canonical(down)
        if canon.digest == sp.digest:
            return
        got = seen.get(canon.digest)
        if got is None or len(R.PRESERVED[move]) > len(R.PRESERVED[got[2]]):
            # Prefer the move that carries the most.
            seen[canon.digest] = (canon, canon.down, move, term)

    for name, gen in (("delete-block", R.pass_delete_block), ("delete-point", R.pass_delete_point),
                      ("beat", R.pass_beat), ("weak", R.pass_weak), ("contract", R.pass_contract),
                      ("delete-cover", R.pass_delete_cover), ("chain-to-v", R.pass_chain_to_v),
                      ("move", R.pass_move)):
        for down, move in gen(sp, {}):
            add(down, move)
    swap = R.make_pass_swap(pool)
    try:
        for down, move in swap(sp, {}, ev):
            add(down, move)
    except R.Timeout:
        pass
    for down, move, term in R.pass_recipe(sp, {}):
        add(down, move, term)
    return sorted(seen.values(), key=lambda t: t[0].key)


# ---------------------------------------------------------------- invariants

def invariants(down: R.Order) -> tuple:
    """(components, χ, sorted integral homology of the components' weak cores)."""
    up = upper_sets(down)
    comps = R.components(down, up)
    homs = []
    for c in comps:
        sub = R.restrict(down, c)
        sup = upper_sets(sub)
        beat = R.beat_core_mask((1 << len(sub)) - 1, sub, sup, linear=True)
        weak = R.weak_core_mask(beat, sub, sup, linear=True)
        homs.append(R.integral_homology(sub, weak))
    return (len(comps), R.euler_characteristic(down), tuple(sorted(homs)))


# ---------------------------------------------------------------- presentations

def word_text(w) -> str:
    letters = "abcdefghijklmnopqrstuvwxyz"
    return "".join(letters[x >> 1].upper() if x & 1 else letters[x >> 1] for x in w) \
        if all((x >> 1) < 26 for x in w) else " ".join(map(str, w))


def pres_text(gens: int, rels) -> str:
    letters = "abcdefghijklmnopqrstuvwxyz"
    g = ",".join(letters[i] for i in range(min(gens, 26))) if gens <= 26 else f"{gens} generators"
    return f"⟨{g} | {', '.join(word_text(r) for r in rels)}⟩"


def pres_key(gens: int, rels) -> tuple:
    """A normal form up to cyclic permutation and inversion of each relator, their order, and
    (for at most 4 generators) signed permutations of the generators."""
    rels = [R.cyclic_reduce(R.free_reduce(tuple(w))) for w in rels]
    rels = [w for w in rels if w]

    def norm(rs):
        return tuple(sorted(R.cyclic_key(w) for w in rs))
    if gens > 4:
        return (gens, norm(rels))
    best = None
    for perm in itertools.permutations(range(gens)):
        for signs in itertools.product((0, 1), repeat=gens):
            m = [2 * perm[i] ^ signs[i] for i in range(gens)]
            k = norm([tuple(m[x >> 1] ^ (x & 1) for x in w) for w in rels])
            if best is None or k < best:
                best = k
    return (gens, best)


def presentation_status(gens: int, rels, settings: R.Settings) -> tuple[frozenset, dict, tuple]:
    """(undecided coordinates, decided {coordinate: (value, rule)}, abelianisation) of the group
    G = ⟨gens | rels⟩ and its presentation complex P (the coordinate `aspherical` is P's), by the
    group-level rules: the reducer's group analysis and small-cancellation rule, then the three
    rule modules on the presentation alone. Count budgets only when `settings` is deterministic."""
    import finite_t0_rules_aspherical as A
    import finite_t0_rules_finite as F
    import finite_t0_rules_groups as G
    rels = [R.cyclic_reduce(R.free_reduce(tuple(w))) for w in rels]
    ab = R.smith_invariants([R.exponent_vector(w, gens) for w in rels], gens)
    ab = (ab[0], tuple(ab[1]))
    facts: dict[str, tuple] = {}

    def put(c, v, why):
        if c in GROUP_COORDS and v is not None and c not in facts:
            facts[c] = (bool(v), why)
    tz = R.tietze_simplify(gens, rels)
    gf = R.analyse_group(tz.gens, tz.rels, None, settings.group_seconds)
    for c, f in (("simply-connected", "trivial"), ("abelian-fundamental-group", "abelian"),
                 ("finite-fundamental-group", "finite"),
                 ("torsion-free-fundamental-group", "torsion_free")):
        put(c, getattr(gf, f), "group analysis")
    if tz.dropped:
        put(R.ASPH, False, "Tietze dropped a relator (S² summand)")
    elif not tz.rels:
        put(R.ASPH, True, "collapses to a graph")
    elif len(tz.rels) == 1 and R.proper_power(tz.rels[0]) is None:
        put(R.ASPH, True, "Lyndon")
    sc = R.small_cancellation(tz.gens, tz.rels) if tz.rels else None
    if sc is not None and not tz.dropped:
        put(R.ASPH, True, f"small cancellation {sc}")
        for c, v, why in R.sc_group_facts(tz.gens, tz.rels, facts.get("simply-connected", (None,))[0]):
            put(c, v, f"small cancellation: {why}")
    if len(facts) < len(GROUP_COORDS):
        with R.rule_budgets(settings), R.cpu_budget(settings.rule_cpu):
            try:
                got = G.settle({"tietze": (gens, [tuple(w) for w in rels]), "tietze_is_space": True,
                                "known": {c: v for c, (v, _) in facts.items()}},
                               tc_limit=settings.rule_tc_limit, seconds=settings.rule_seconds)
                for c, (v, why) in got.items():
                    put(c, v, "rules-groups: " + why)
                if len(facts) < len(GROUP_COORDS):
                    got = A.presentation_facts(gens, rels, settings.rule_seconds / 5)
                    for c, (v, why) in got.items():
                        put(c, v, "rules-aspherical: " + why)
                if len(facts) < len(GROUP_COORDS):
                    f = F.Facts()
                    F.analyse_presentation(gens, list(rels), f, "presentation", settings.rule_seconds)
                    for c, (v, why) in f.values.items():
                        put(c, v, "rules-finite: " + why)
            except (R.RuleBudget, R.Timeout, AssertionError, RecursionError):
                pass
    undecided = frozenset(c for c in GROUP_COORDS if c not in facts)
    return undecided, facts, ab


def presentation_moves(gens: int, rels):
    """Smaller presentations, coarse to fine: drop a relator, drop a generator (set to 1),
    delete an adjacent pair of letters, delete a letter."""
    rels = [tuple(w) for w in rels]
    for i in range(len(rels)):
        yield "drop-relator", gens, rels[:i] + rels[i + 1:]
    for g in range(gens):
        def kill(w, g=g):
            return tuple(x - 2 * ((x >> 1) > g) for x in w if x >> 1 != g)
        yield "drop-generator", gens - 1, [kill(w) for w in rels]
    for i, w in enumerate(rels):
        for j in range(len(w) - 1):
            yield "delete-pair", gens, rels[:i] + [w[:j] + w[j + 2:]] + rels[i + 1:]
    for i, w in enumerate(rels):
        for j in range(len(w)):
            yield "delete-letter", gens, rels[:i] + [w[:j] + w[j + 1:]] + rels[i + 1:]


def reduce_presentation(gens: int, rels, settings: R.Settings, max_tests: int) -> dict:
    """Greedy reduction keeping the undecided set and the abelianisation."""
    rels = [R.cyclic_reduce(R.free_reduce(tuple(w))) for w in rels]
    rels = [w for w in rels if w]
    target, facts, ab = presentation_status(gens, rels, settings)
    out = {"start": pres_text(gens, rels), "start_size": (gens, sum(map(len, rels))),
           "undecided": sorted(target), "abelianisation": ab, "tests": 0, "moves": []}
    if not target:
        out.update(final=pres_text(gens, rels), gens=gens, rels=[list(w) for w in rels],
                   decided={c: list(v) for c, v in facts.items()}, key=repr(pres_key(gens, rels)))
        return out
    size = lambda g, rs: (sum(map(len, rs)), g, len(rs))   # noqa: E731
    seen = {pres_key(gens, rels)}
    tests = 0
    progress = True
    while progress and tests < max_tests:
        progress = False
        for move, g2, r2 in presentation_moves(gens, rels):
            r2 = [R.cyclic_reduce(R.free_reduce(w)) for w in r2]
            r2 = [w for w in r2 if w]
            if size(g2, r2) >= size(gens, rels):
                continue
            k = pres_key(g2, r2)
            if k in seen:
                continue
            seen.add(k)
            tests += 1
            und, f2, ab2 = presentation_status(g2, r2, settings)
            if und == target and ab2 == ab:
                gens, rels, facts = g2, r2, f2
                out["moves"].append(move)
                progress = True
                break
            if tests >= max_tests:
                break
    out.update(tests=tests, final=pres_text(gens, rels), gens=gens, rels=[list(w) for w in rels],
               decided={c: list(v) for c, v in facts.items()}, key=repr(pres_key(gens, rels)),
               exhausted=tests >= max_tests)
    return out


# ---------------------------------------------------------------- reduction of an undecided candidate

def full_status(ev: R.Evaluator, down: R.Order) -> R.Space:
    sp = ev.evaluate(down)
    return sp


def reduce_candidate(down: R.Order, settings: R.Settings, max_tests: int, pres_tests: int,
                     index: R.CoreIndex | None = None) -> dict:
    """Reduce an undecided candidate (see the module docstring). Deterministic given the
    settings, the budgets and the core index (`RED-index.json` as read at the start of a run;
    an empty index in the tests). Nothing is carried from the witness the candidate came from,
    so a core can be undecided on a coordinate the resolution phase carried."""
    allowed = R.load_allowed()
    ev = R.Evaluator(allowed, {}, index if index is not None else R.CoreIndex(), settings, {})
    sp = full_status(ev, down)
    out = {"start_n": sp.n, "start_digest": sp.digest, "status_det": sp.status}
    if sp.status == "deferred":
        return out
    if sp.status != "pending":
        out["note"] = "decided under the deterministic budgets"
        out["row"] = R.row_string(sp.row()) if sp.status == "realises" else None
        return out
    target = frozenset(sp.unknown(PROPERTIES))
    inv = invariants(sp.down)
    out["undecided"] = sorted(target)
    out["invariants"] = repr(inv)
    cur = sp
    tests = 0
    moves = []
    progress = True
    passes = (("beat", R.pass_beat), ("weak", R.pass_weak), ("delete-block", R.pass_delete_block),
              ("delete-point", R.pass_delete_point), ("contract", R.pass_contract),
              ("delete-cover", R.pass_delete_cover), ("chain-to-v", R.pass_chain_to_v))
    seen = {cur.digest}
    scanned = 0
    max_scanned = 40 * max_tests     # candidates whose invariants are compared (cheap)

    def spent() -> bool:
        return tests >= max_tests or scanned >= max_scanned
    while progress and not spent():
        progress = False
        for name, gen in passes:
            for cand, move in gen(cur, {}):
                if not cand:
                    continue
                canon = R.canonical(cand)
                if canon.digest in R.DEFERRED_DIGESTS or canon.digest in seen or not canon.key < cur.key:
                    continue
                seen.add(canon.digest)
                scanned += 1
                if invariants(canon.down) == inv:
                    tests += 1        # a full (deterministic) evaluation
                    c_sp = ev.evaluate(canon.down, canon=canon)
                    if c_sp.status == "pending" and frozenset(c_sp.unknown(PROPERTIES)) == target:
                        cur = c_sp
                        moves.append(move)
                        progress = True
                        break
                if spent():
                    break
            if progress or spent():
                break
    out.update(n=cur.n, digest=cur.digest, covers=[[lo, hi] for hi, lo in cur.canon.encoding],
               tests=tests, scanned=scanned, moves=moves, exhausted=spent(),
               established={c: list(v) for c, v in cur.est.items()},
               checks={c: list(cur.checks.get(c, []))[-6:] for c in target},
               consistent_rows=[R.row_string(r) for r in ev.consistent(cur)])
    # Presentations of the components with an undecided group coordinate.
    pres = []
    if target & set(GROUP_COORDS):
        profiles = ev.comp_profiles(cur)
        for pr in profiles:
            if all(c in pr.facts for c in GROUP_COORDS) or pr.pres is None:
                continue
            tz, h = pr.pres
            got = reduce_presentation(tz.gens, tz.rels, settings, pres_tests)
            got.update(component=pr.canon.digest, height=h, dropped=tz.dropped,
                       component_undecided=[c for c in GROUP_COORDS if c not in pr.facts])
            pres.append(got)
    out["presentations"] = pres
    return out


# ---------------------------------------------------------------- the worker

_STATE: dict = {}


def resolve_witness(rec: dict, cap: int, known: set) -> dict:
    """Fully resolve the first `cap` neighbours of one witness (skipping digests in `known`)."""
    ctx = _STATE
    ev = R.Evaluator(ctx["allowed"], {}, ctx["index"], resolve_settings(), {})
    parent = R.space_of_record(rec)
    parent = ev.cache.setdefault(parent.digest, parent)
    cands = [candidate for candidate in neighbours(parent, ctx["pool"], ev)
             if candidate[0].digest not in R.DEFERRED_DIGESTS]
    total = len(cands)
    cands = cands[:cap]
    results = []
    for canon, down, move, term in cands:
        if canon.digest in known:
            results.append({"digest": canon.digest, "cached": True, "move": move})
            continue
        carried = {c: (parent.est[c][0], f"carried:{move}:{parent.digest[:12]}")
                   for c in R.PRESERVED[move] if c in parent.est}
        t0 = time.time()
        try:
            sp = ev.evaluate(down, carried, origin=f"{move}:{parent.digest[:12]}", canon=canon)
        except R.Timeout:
            results.append({"digest": canon.digest, "n": canon.n, "move": move, "status": "error",
                            "error": "timeout"})
            continue
        res = {"digest": sp.digest, "n": sp.n, "relations": R.relations(sp.down), "move": move,
               "status": sp.status, "seconds": round(time.time() - t0, 2)}
        if sp.status == "realises":
            res["row"] = R.row_string(sp.row())
            res["key"] = [sp.n, res["relations"]]
            res["record"] = R.record_of(sp, {"pass": f"neighbourhood:{move}", "parent": parent.digest,
                                             "parent_n": parent.n, "parent_row": rec["row"],
                                             "time": time.time()})
            if term is not None:
                res["record"]["recipe"] = term
        elif sp.status == "pending":
            unknown = sp.unknown(PROPERTIES)
            res["undecided"] = unknown
            res["checks"] = {c: list(sp.checks.get(c, []))[-6:] for c in unknown}
            res["covers"] = [[lo, hi] for hi, lo in sp.canon.encoding]
            res["consistent_rows"] = [R.row_string(r) for r in ev.consistent(sp)]
        else:
            res["contradictions"] = ev.contradictions[-3:]
        results.append(res)
    return {"kind": "witness", "row": rec["row"], "digest": rec["digest"], "n": rec["n"],
            "neighbours": total, "evaluated": len(cands), "results": results,
            "rule_contradictions": [c for c in ev.contradictions if c.get("kind") == "rule"],
            "stats": ev.stats}


def _work(task: tuple, conn) -> None:
    signal.signal(signal.SIGINT, signal.SIG_DFL)
    signal.signal(signal.SIGTERM, signal.SIG_DFL)
    try:
        if task[0] == "witness":
            _, rec, cap, known = task
            res = resolve_witness(rec, cap, known)
        else:
            _, digest, n, covers, max_tests, pres_tests = task
            down = R.from_covers(n, [tuple(p) for p in covers])
            res = {"kind": "reduce", "candidate": digest,
                   **reduce_candidate(down, reduce_settings(), max_tests, pres_tests,
                                      _STATE.get("index"))}
    except Exception as e:
        import traceback
        res = {"kind": task[0], "error": repr(e), "traceback": traceback.format_exc(),
               "task": task[1] if task[0] == "reduce" else task[1]["row"]}
    conn.send(res)
    conn.close()


# ---------------------------------------------------------------- state and aggregation

def read_jsonl(path: Path) -> list[dict]:
    if not path.exists():
        return []
    out = []
    for line in path.read_text().splitlines():
        try:
            out.append(json.loads(line))
        except json.JSONDecodeError:
            pass          # a torn last line after a kill
    return out


def aggregate(results: list[dict], reductions: list[dict], best_n: dict[str, int],
              improvements: dict[str, dict]) -> tuple[dict, dict]:
    """(stats, cores) from the logs."""
    by_digest = {r["digest"]: r for r in results if not r.get("cached") and "status" in r}
    per_pass: dict = defaultdict(lambda: Counter())
    per_band: dict = defaultdict(lambda: Counter())
    per_coord: Counter = Counter()
    witnesses = set()
    for r in results:
        if r.get("cached") or "status" not in r:
            continue
        witnesses.add(r.get("parent"))
        st = "resolved" if r["status"] == "realises" else r["status"]
        per_pass[r["move"]][st] += 1
        per_band[band(r["n"])][st] += 1
        for c in r.get("undecided", ()):
            per_coord[c] += 1
    undecided = [d for d, r in by_digest.items() if r["status"] == "pending"]
    cores: dict[str, dict] = {}
    pres: dict[str, dict] = {}
    for red in reductions:
        if "digest" not in red:
            continue
        orig = by_digest.get(red["candidate"], {})
        c = cores.setdefault(red["digest"], {
            "digest": red["digest"], "n": red["n"], "covers": red["covers"],
            "undecided": red["undecided"], "checks": red["checks"],
            "established": red["established"], "invariants": red["invariants"],
            "consistent_rows": red["consistent_rows"],
            "rows_at_stake": sorted({r for r in red["consistent_rows"]
                                     if red["n"] < best_n.get(r, 10**9)}),
            "presentations": red.get("presentations", []),
            "originals": []})
        c["originals"].append({"candidate": red["candidate"], "n": red.get("start_n"),
                               "parent_row": orig.get("parent_row"), "move": orig.get("move"),
                               "rows": orig.get("consistent_rows", [])})
        for p in red.get("presentations", []):
            e = pres.setdefault(p["key"], {"presentation": p["final"], "undecided": p["undecided"],
                                           "abelianisation": p["abelianisation"], "cores": []})
            if red["digest"] not in e["cores"]:
                e["cores"].append(red["digest"])
    for c in cores.values():
        c["original_rows"] = sorted({r for o in c["originals"] for r in o["rows"]})
    stats = {
        "time": time.time(),
        "witnesses_done": len({r.get("parent") for r in results}),
        "candidates": len(by_digest),
        "resolved": sum(1 for r in by_digest.values() if r["status"] == "realises"),
        "undecided": len(undecided),
        "contradictions": sum(1 for r in by_digest.values() if r["status"] == "contradiction"),
        "errors": sum(1 for r in by_digest.values() if r["status"] == "error"),
        "reduced": len([x for x in reductions if "digest" in x]),
        "decided_under_deterministic_budgets": len([x for x in reductions if "digest" not in x
                                                    and "error" not in x]),
        "distinct_cores": len(cores),
        "distinct_presentations": len(pres),
        "spray_improvements": len(improvements),
        "per_pass": {k: dict(v) for k, v in sorted(per_pass.items())},
        "per_band": {k: dict(v) for k, v in sorted(per_band.items(), key=lambda kv: int(kv[0].split("-")[0].lstrip(">")))},
        "per_coordinate_undecided": dict(per_coord.most_common()),
        "improvements": [{"row": r, "n": rec["n"], "old_n": rec.get("old_n"),
                          "pass": rec["provenance"]["pass"]} for r, rec in sorted(improvements.items())],
    }
    return stats, {"cores": sorted(cores.values(), key=lambda c: (c["n"], c["digest"])),
                   "presentations": sorted(pres.values(), key=lambda p: (len(p["presentation"]), p["presentation"]))}


def stats_table(stats: dict) -> str:
    lines = [f"witnesses done {stats['witnesses_done']}; candidates {stats['candidates']}: resolved "
             f"{stats['resolved']}, undecided {stats['undecided']}, contradictions "
             f"{stats['contradictions']}, errors {stats['errors']}",
             f"reduced {stats['reduced']} undecided candidates -> {stats['distinct_cores']} distinct "
             f"cores, {stats['distinct_presentations']} distinct presentations; "
             f"{stats['decided_under_deterministic_budgets']} decided under the deterministic budgets",
             f"spray improvements: {stats['spray_improvements']}",
             "", "| pass | resolved | undecided | other | rate |", "|---|---|---|---|---|"]
    for k, v in stats["per_pass"].items():
        tot = sum(v.values())
        lines.append(f"| {k} | {v.get('resolved', 0)} | {v.get('pending', 0)} | "
                     f"{tot - v.get('resolved', 0) - v.get('pending', 0)} | "
                     f"{v.get('resolved', 0) / tot:.1%} |")
    lines += ["", "| candidate size | resolved | undecided | rate |", "|---|---|---|---|"]
    for k, v in stats["per_band"].items():
        tot = sum(v.values())
        lines.append(f"| {k} | {v.get('resolved', 0)} | {v.get('pending', 0)} | "
                     f"{v.get('resolved', 0) / tot:.1%} |")
    lines += ["", "| coordinate | candidates undecided |", "|---|---|"]
    for k, v in stats["per_coordinate_undecided"].items():
        lines.append(f"| {k} | {v} |")
    return "\n".join(lines)


# ---------------------------------------------------------------- the driver

def run(args) -> None:
    import multiprocessing as mp
    from multiprocessing.connection import wait

    out, _, _, index = R.load_state()
    allowed = R.load_allowed()
    best = {R.string_row(rec["row"]): rec for rec in out["witnesses"]}
    best_key = {R.row_string(r): R.record_key(rec) for r, rec in best.items()}
    _STATE.update(allowed=allowed, index=index, pool=R.build_pool(best))
    progress = json.loads(PROGRESS.read_text()) if PROGRESS.exists() else {"done": []}
    done = set(progress["done"])
    results = read_jsonl(RESULTS)
    reductions = read_jsonl(REDUCTIONS)
    known = {r["digest"] for r in results if not r.get("cached") and "status" in r}
    reduced = {x.get("candidate") for x in reductions}
    improvements: dict[str, dict] = {}
    if IMPROVEMENTS.exists():
        for rec in json.loads(IMPROVEMENTS.read_text())["witnesses"]:
            improvements[rec["row"]] = rec
    for r, rec in improvements.items():
        if R.record_key(rec) < best_key.get(r, R.NO_WITNESS):
            best_key[r] = R.record_key(rec)
    witnesses = sorted((rec for rec in best.values() if args.min_points <= rec["n"] <= args.max_points
                        and rec["digest"] not in done), key=R.record_key)
    if args.limit:
        witnesses = witnesses[:args.limit]
    # Priority queue: (n, kind order, tiebreak, task). Reductions of small candidates go first.
    queue: list = []
    counter = itertools.count()
    for rec in witnesses:
        heapq.heappush(queue, (rec["n"], 1, next(counter), ("witness", rec)))
    by_digest = {r["digest"]: r for r in results if not r.get("cached") and "status" in r}
    for d, r in by_digest.items():
        if r["status"] == "pending" and d not in reduced and d not in R.DEFERRED_DIGESTS and r.get("covers"):
            heapq.heappush(queue, (r["n"], 0, next(counter),
                                   ("reduce", d, r["n"], r["covers"], args.reduce_tests, args.pres_tests)))
    res_file = RESULTS.open("a")
    red_file = REDUCTIONS.open("a")
    ctx = mp.get_context("fork")
    running: dict = {}
    last_save = 0.0
    best_n = {r: k[0] for r, k in best_key.items()}

    def save() -> None:
        stats, cores = aggregate(results, reductions, best_n, improvements)
        stats["witnesses_done"] = len(done)
        stats["cap"] = args.cap
        stats["reduce_tests"] = args.reduce_tests
        stats["pres_tests"] = args.pres_tests
        R.write_json(STATS, stats)
        R.write_json(CORES, {"note": "distinct reduced cores of the undecided neighbourhood "
                                     "candidates (finite_t0_neighbourhood.py); input for a later "
                                     "agent round", **cores})
        R.write_json(PROGRESS, {"done": sorted(done)})
        R.write_json(IMPROVEMENTS, {"properties": list(PROPERTIES),
                                    "note": "neighbourhood candidates smaller than the best of their "
                                            "row when found; merge with finite_t0_reduce.py adopt",
                                    "witnesses": [improvements[r] for r in sorted(improvements)]})

    def handle(res: dict) -> None:
        if "error" in res:
            print("error:", res.get("task"), res["error"], file=sys.stderr, flush=True)
            if res["kind"] == "reduce":
                rec = {"candidate": res.get("task"), "error": res["error"]}
                reductions.append(rec)
                red_file.write(json.dumps(rec) + "\n")
                red_file.flush()
            return
        if res["kind"] == "witness":
            for c in res["rule_contradictions"]:
                print("RULE CONTRADICTION", json.dumps(c)[:400], file=sys.stderr, flush=True)
            for r in res["results"]:
                r["parent"] = res["digest"]
                r["parent_row"] = res["row"]
                if r.get("cached") or "status" not in r:
                    continue
                if r["digest"] in known:
                    continue
                known.add(r["digest"])
                rec = r.pop("record", None)
                if r["status"] == "realises" and rec is not None:
                    key = R.record_key(rec)
                    if key < best_key.get(r["row"], R.NO_WITNESS):
                        rec["old_n"] = best_n.get(r["row"])
                        improvements[r["row"]] = rec
                        best_key[r["row"]] = key
                        best_n[r["row"]] = rec["n"]
                        r["improves"] = True
                        print(f"improvement: row {r['row']} {rec['old_n']} -> {rec['n']} "
                              f"({r['move']} of {res['n']})", flush=True)
                results.append(r)
                res_file.write(json.dumps(r) + "\n")
                if r["status"] == "pending" and r["digest"] not in reduced:
                    reduced.add(r["digest"])
                    heapq.heappush(queue, (r["n"], 0, next(counter),
                                           ("reduce", r["digest"], r["n"], r["covers"],
                                            args.reduce_tests, args.pres_tests)))
            res_file.flush()
            done.add(res["digest"])
            print(f"witness {res['row']} ({res['n']} points): {res['evaluated']}/{res['neighbours']} "
                  f"neighbours, {sum(1 for r in res['results'] if r.get('status') == 'pending')} "
                  f"undecided", flush=True)
        else:
            reductions.append(res)
            red_file.write(json.dumps(res) + "\n")
            red_file.flush()
            if "digest" in res:
                print(f"reduced {res['candidate'][:12]} ({res['start_n']} -> {res['n']} points, "
                      f"undecided {res['undecided']})", flush=True)

    def stop(signum, frame):
        raise KeyboardInterrupt
    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)
    try:
        while queue or running:
            while queue and len(running) < args.jobs:
                _, _, _, task = heapq.heappop(queue)
                if task[0] == "witness":
                    task = ("witness", task[1], args.cap, set(known))
                recv, send = ctx.Pipe(duplex=False)
                proc = ctx.Process(target=_work, args=(task, send))
                proc.start()
                send.close()
                running[recv] = (proc, task)
            for conn in wait(list(running), timeout=30):
                proc, task = running.pop(conn)
                try:
                    res = conn.recv()
                except EOFError:
                    res = {"kind": task[0], "error": "worker died",
                           "task": task[1] if task[0] == "reduce" else task[1]["row"]}
                proc.join()
                handle(res)
            if time.time() - last_save > 60:
                save()
                last_save = time.time()
        save()
        print("finished", flush=True)
    except KeyboardInterrupt:
        print("interrupted; saving", file=sys.stderr, flush=True)
        for conn, (proc, task) in running.items():
            proc.terminate()
        save()
        raise SystemExit(130)
    finally:
        res_file.close()
        red_file.close()


def show_stats(args) -> None:
    stats = json.loads(STATS.read_text())
    print(stats_table(stats))


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="command", required=True)
    r = sub.add_parser("run")
    r.add_argument("--jobs", type=int, default=4)
    r.add_argument("--cap", type=int, default=120, help="neighbours per witness, smallest first")
    r.add_argument("--max-points", type=int, default=10**9)
    r.add_argument("--min-points", type=int, default=0)
    r.add_argument("--limit", type=int, default=0, help="at most this many witnesses (testing)")
    r.add_argument("--reduce-tests", type=int, default=150)
    r.add_argument("--pres-tests", type=int, default=200)
    r.add_argument("--state-dir", default=None, help="write the NBHD-* files here (testing)")
    s = sub.add_parser("stats")
    s.add_argument("--state-dir", default=None, help="directory containing the NBHD-* files")
    args = p.parse_args()
    if getattr(args, "state_dir", None):
        d = Path(args.state_dir)
        d.mkdir(parents=True, exist_ok=True)
        g = globals()
        for name in ("RESULTS", "REDUCTIONS", "PROGRESS", "CORES", "STATS", "IMPROVEMENTS"):
            g[name] = d / g[name].name
    if args.command == "run":
        run(args)
    else:
        show_stats(args)


if __name__ == "__main__":
    main()
