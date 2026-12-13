"""Diagnose the minimal gaps of the projected finite T₀ coverage.

A minimal gap is a partial assignment to the 23 projected coordinates of
`finite_poset_constructions.py` (or, with `--properties full`, to all 32
coordinates of `finite_poset_search.py`) that some allowed complete projection
satisfies, that no computed witness satisfies, and that every proper
sub-assignment of which is witnessed. For each gap this tool reports

1. its literals and its allowed (hence unwitnessed) completions;
2. for each completion, the witnessed projections at minimum Hamming
   distance, the literals in which they differ, and a named witness poset;
3. the smallest repair sets: the gap literals violated by the witnesses
   that come closest to satisfying the whole gap;
4. whether each repair set involves only core-sensitive coordinates (a
   candidate for decorating the nearest witness with beat points), only
   core-invariant coordinates (a new core is needed), or both;
5. bounded evidence for a missing rule: the exhaustive catalogue size,
   the near misses (witnesses of the gap with one literal dropped), and the
   short gaps (at most four literals by default) whose negations, if proved,
   would exclude every allowed completion of the gap. These short clauses
   are conjectures checked only against the computed witnesses.

A coordinate is core-invariant if it never changes when one beat point is
added to or removed from a finite poset, so that it depends only on the
beat-point core. `CORE_INVARIANCE` records the classification with its
justification; `--beat-check N` tests it on every one-point beat extension
of every poset with fewer than N points.

Inputs are the frontier report whose `candidate_profiles` enumerate the
theory's allowed profiles (with the Lean exclusion rules already applied),
an exhaustive catalogue from `finite_poset_search.py`, and further witness
reports. All results are computational and await Lean certificates.
"""

from __future__ import annotations

import argparse
from collections.abc import Iterable, Iterator, Sequence
from dataclasses import dataclass
from itertools import chain, combinations
import json
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))

from finite_poset_constructions import (  # noqa: E402
    NINE, PROJECTED, minimal_gaps, sat_fixed_point_free_map, satisfies,
)
from finite_poset_search import (  # noqa: E402
    CORE_INVARIANT, PROPERTIES, Order, beat_core, bits, covers as covers_of, decoration_values,
    evaluate, posets_by_size, upper_sets,
)

# The coordinates diagnosed: the 23 projected ones by default, or all 32 (`use_properties`).
PROPS: tuple[str, ...] = PROJECTED
WIDTH = len(PROPS)
INDEX = {p: i for i, p in enumerate(PROPS)}


def use_properties(props: Sequence[str]) -> None:
    """Diagnose over these coordinates (in this order) from now on."""
    global PROPS, WIDTH, INDEX
    PROPS = tuple(props)
    WIDTH = len(PROPS)
    INDEX = {p: i for i, p in enumerate(PROPS)}

# Whether each coordinate is unchanged by adding or removing one beat point
# (equivalently, depends only on the beat-point core). "invariant" entries
# carry an argument; "sensitive" entries carry a pair of small posets with
# the same core that differ in the coordinate.
CORE_INVARIANCE: dict[str, tuple[str, str]] = {
    "discrete": ("sensitive", "a point is discrete; the two-point chain, with the same core, is not"),
    "indiscrete": ("sensitive", "a point has at most one point; the two-point chain does not"),
    "empty": ("invariant", "a beat point is added beside an existing point, and removing one leaves "
                           "the point it beats"),
    "size-one": ("sensitive", "a point versus the two-point chain"),
    "almost-discrete": ("sensitive", "the two-point chain has one nonmaximal point; the three-point "
                                     "chain has two"),
    "uniquely-homogeneous": ("sensitive", "a point versus the two-point chain"),
    "rigid": ("sensitive", "the two-point chain is rigid; adding a second beat point below its top "
                           "gives a swappable pair"),
    "abelian-homeomorphism-group": ("sensitive", "a point has trivial group; three minimal points "
                                                 "below one maximum (same core) give S₃"),
    "normal": ("sensitive", "a point is normal; one maximum above two minima, with the same core, "
                            "has a point above two minimal points"),
    "completely-normal": ("sensitive", "the same pair: a principal lower set with two minima is "
                                       "not a chain"),
    "semiregular": ("sensitive", "a point is semiregular; the two-point chain is not, since its "
                                 "minimum lies in the interior of the closure of the maximum"),
    "extremally-disconnected": ("sensitive", "a point versus one minimum below two maxima"),
    "dim-at-most-one": ("sensitive", "a point versus one maximum above three minima"),
    "connected": ("invariant", "removing a beat point is a strong deformation retraction, so path "
                               "components correspond"),
    "hereditarily-connected": ("sensitive", "the two-point chain versus one maximum above two minima"),
    "hyperconnected": ("sensitive", "a point versus one minimum below two maxima"),
    "ultraconnected": ("sensitive", "a point versus one maximum above two minima"),
    "biconnected": ("sensitive", "the three-point chain is biconnected; the four-point chain is not"),
    "has-dispersion-point": ("sensitive", "the two-point chain versus a four-point chain"),
    "fixed-point-property": (
        "invariant",
        "if x is a beat point of P and y the point it beats, r(x) = y retracts P onto P - x, so the "
        "property passes from P to P - x. Conversely, if f on P has no fixed point, r∘f fixes some z "
        "in P - x, so f(z) = x and z = y. Then x is comparable with y, so f(x) is comparable with "
        "f(y) = x, and the iterates of f from x form a monotone sequence that stops at a fixed point"),
    "homeomorphism-fixed-point-property": ("sensitive", "a point versus two points below one maximum, "
                                                        "which can be exchanged"),
    "h-space": ("invariant", "by Stong's theorem a finite T₀ space admits an H-space structure exactly "
                             "when some component is contractible, and beat-point removal is a "
                             "homotopy equivalence preserving components"),
    "euler-characteristic-zero": ("invariant", "beat-point removal is a homotopy equivalence, and the "
                                               "Euler characteristic is that of the order complex"),
    **{p: ("invariant", "beat-point removal is a strong deformation retraction preserving path "
                        "components, and the property depends only on the homotopy groups or the singular "
                        "homology of each path component (or of the whole space)") for p in NINE},
}


# For some core-sensitive coordinates one value passes from a poset to its
# core (removing a beat point never changes it). Then a decoration of a core
# can only realize that value if the core already has it. Entries marked
# "proved" carry an argument; the rest are filled in from `--beat-check`.
_MINIMA = ("removing a beat point never increases the number of minimal points below any point: "
           "a removed minimal point x has a least point u above it, every point above x lies above u, "
           "and u replaces x if it becomes minimal")
PASSES_TO_CORE: dict[str, tuple[bool, str]] = {
    "discrete": (True, "a discrete space has no beat points"),
    "indiscrete": (True, "a space with at most one point has no beat points"),
    "size-one": (True, "a point has no beat points"),
    "uniquely-homogeneous": (True, "a discrete space has no beat points"),
    "normal": (True, "normality says each point lies above at most one minimal point; " + _MINIMA),
    "dim-at-most-one": (True, "covering dimension at most one says each point lies above at most two "
                              "minimal points; " + _MINIMA),
    "ultraconnected": (True, "at most one minimal point; " + _MINIMA),
    "extremally-disconnected": (True, "each point lies below at most one maximal point; dual to normal"),
    "hyperconnected": (True, "at most one maximal point; dual to ultraconnected"),
    "completely-normal": (True, "complete normality is hereditary"),
    "hereditarily-connected": (True, "a subset of a chain is a chain"),
    "biconnected": (True, "nonempty biconnected finite posets are points, stars and the three-point chain "
                          "(a finite-space rule of finite_poset_frontier.py); removing a beat point "
                          "leaves one of these"),
    "has-dispersion-point": (True, "a finite poset with a dispersion point is a point or a star (a "
                                   "finite-space rule of finite_poset_frontier.py); its beat points are "
                                   "leaves, or the centre of the two-point chain"),
}


def literal_mask(literals: Iterable[str]) -> tuple[int, int]:
    """The coordinates a partial assignment fixes, and their required values."""
    care = value = 0
    for literal in literals:
        bit = 1 << INDEX[literal.removeprefix("~")]
        care |= bit
        if not literal.startswith("~"):
            value |= bit
    return care, value


def literals_of(mask: int, care: int) -> list[str]:
    return [p if mask >> i & 1 else "~" + p for i, p in enumerate(PROPS) if care >> i & 1]


def project(values: dict) -> int | None:
    if any(values.get(p) is None for p in PROPS):
        return None
    return sum(1 << i for i, p in enumerate(PROPS) if values[p])


def allowed_projections(frontier: dict, forbidden: Sequence[Sequence[str]] = ()) -> set[int]:
    """Project every allowed profile of a complete frontier enumeration."""
    if not frontier.get("candidate_enumeration_complete", True):
        raise ValueError("the frontier's candidate enumeration is incomplete")
    indices = [frontier["properties"].index(p) for p in PROPS]
    rows = chain.from_iterable(frontier["candidate_profiles"].values())
    allowed = {sum(1 << i for i, j in enumerate(indices) if row[j] == "1") for row in rows}
    for literals in forbidden:
        care, value = literal_mask(literals)
        allowed = {p for p in allowed if p & care != value}
    return allowed


@dataclass
class Witness:
    label: str
    source: str
    n: int
    profile: int
    covers: list | None = None


def read_witnesses(documents: Iterable[tuple[str, dict]], catalogue: str | None = None) -> list[Witness]:
    """Complete projections from witness reports; a name field labels the poset."""
    found = []
    for source, document in documents:
        for i, witness in enumerate(document["witnesses"]):
            profile = project(witness["values"])
            if profile is not None:
                label = witness.get("name") or f"{source}#{i}"
                kind = "catalogue" if source == catalogue else source
                found.append(Witness(label, kind, witness["n"], profile, witness.get("covers")))
    return found


def best_witnesses(witnesses: Iterable[Witness]) -> dict[int, Witness]:
    """The smallest witness of each projection (earlier inputs win ties)."""
    best: dict[int, Witness] = {}
    for w in witnesses:
        if w.profile not in best or w.n < best[w.profile].n:
            best[w.profile] = w
    return best


def describe(w: Witness) -> dict:
    return {"label": w.label, "source": w.source, "n": w.n}


def order_from_covers(n: int, cover_pairs: Iterable[Sequence[int]]) -> Order:
    """Rebuild a poset from cover pairs (below, above) along a linear extension."""
    lower = [1 << i for i in range(n)]
    for i, j in cover_pairs:
        if not 0 <= i < j < n:
            raise ValueError("covers must respect the witness's linear extension")
        lower[j] |= 1 << i
    for j in range(n):
        for i in bits(lower[j] ^ (1 << j)):
            lower[j] |= lower[i]
    return tuple(lower)


def core_of(order: Order) -> Order:
    """The beat-point core, relabelled along a linear extension."""
    kept = list(bits(beat_core((1 << len(order)) - 1, order, upper_sets(order))))
    return tuple(sum(1 << a for a, x in enumerate(kept) if order[y] >> x & 1) for y in kept)


def blocked_by_core(literals: Iterable[str], core_values: dict) -> list[str]:
    """Literals whose value passes to the core but fails there: no decoration can supply them."""
    return [l for l in literals
            if (name := l.removeprefix("~")) in PASSES_TO_CORE
            and PASSES_TO_CORE[name][0] is (not l.startswith("~"))
            and core_values[name] is not PASSES_TO_CORE[name][0]]


def classify(literals: Iterable[str]) -> str:
    kinds = {CORE_INVARIANCE[l.removeprefix("~")][0] for l in literals}
    if "unknown" in kinds:
        return "unknown"
    if kinds == {"sensitive"}:
        return "decorate"
    if kinds == {"invariant"}:
        return "new-core"
    return "mixed"


def summarize_classes(classes: Sequence[str]) -> str:
    """A gap is a decoration candidate if any of its smallest repair sets is."""
    for kind in ("decorate", "mixed", "unknown", "new-core", "decorate-blocked"):
        if kind in classes:
            return kind
    return "none"


def diagnose(allowed: set[int], witnesses: Sequence[Witness], gaps: Sequence[Sequence[str]] | None = None,
             *, catalogue_points: int | None = None, max_rule_literals: int = 4,
             representatives: int = 3, probe_limit: int = 0, probe_max_points: int = 40) -> dict:
    best = best_witnesses(witnesses)
    cores: dict[int, dict | None] = {}

    def core_values(w: Witness) -> dict | None:
        if w.profile not in cores:
            cores[w.profile] = None if w.covers is None else {
                "n": len(core := core_of(order_from_covers(w.n, w.covers))),
                **evaluate(core, has_fixed_point_free_map=sat_fixed_point_free_map)}
        return cores[w.profile]

    seen = set(best) & allowed
    outside = sorted(set(best) - allowed)
    if gaps is None:
        gaps = minimal_gaps(allowed, seen, PROPS)
    gaps = [list(g) for g in gaps]
    full = (1 << WIDTH) - 1
    masks = [literal_mask(g) for g in gaps]
    completions = [sorted(p for p in allowed - seen if p & care == value) for care, value in masks]
    short = [i for i, g in enumerate(gaps) if len(g) <= max_rule_literals]

    def extends(profile: int, i: int) -> bool:
        care, value = masks[i]
        return profile & care == value

    report = []
    for i, (gap, (care, value), comps) in enumerate(zip(gaps, masks, completions)):
        if any(extends(p, i) for p in seen):
            raise ValueError(f"gap {gap} is satisfied by a witness")
        nearest = []
        for profile in comps:
            distance = min((profile ^ p).bit_count() for p in seen)
            closest = sorted((p for p in seen if (profile ^ p).bit_count() == distance),
                             key=lambda p: (best[p].n, best[p].label))
            nearest.append({
                "completion": literals_of(profile, full),
                "distance": distance,
                "count": len(closest),
                "nearest": [{"needs": literals_of(profile, profile ^ p), **describe(best[p])}
                            for p in closest[:representatives]],
            })
        # Repair sets: the gap literals a witness violates, at minimum size.
        violated = {p: (p ^ value) & care for p in seen}
        size = min(v.bit_count() for v in violated.values())
        repairs: dict[int, list[int]] = {}
        for p, v in violated.items():
            if v.bit_count() == size:
                repairs.setdefault(v, []).append(p)
        repair_sets = []
        for v, profiles in sorted(repairs.items(), key=lambda kv: literals_of(value, kv[0])):
            profiles.sort(key=lambda p: (best[p].n, best[p].label))
            lits = literals_of(value, v)
            kind = classify(lits)
            shown = []
            for p in profiles[:representatives]:
                entry = describe(best[p])
                if kind == "decorate" and (values := core_values(best[p])) is not None:
                    entry["core_points"] = values["n"]
                    entry["blocked_by_core"] = blocked_by_core(gap, values)
                shown.append(entry)
            if kind == "decorate":
                checked = [p for p in profiles if core_values(best[p]) is not None]
                if checked and all(blocked_by_core(gap, core_values(best[p])) for p in checked):
                    kind = "decorate-blocked"
            repair_sets.append({
                "violates": lits,
                "class": kind,
                "witness_count": len(profiles),
                "witnesses": shown,
                "_bases": [best[p] for p in profiles[:representatives]],
            })
        probes = []
        if probe_limit:
            for r in repair_sets:
                if r["class"] != "decorate":
                    continue
                for entry, w in zip(r["witnesses"], r["_bases"]):
                    if w.covers is None or w.n > probe_max_points or entry.get("blocked_by_core"):
                        continue
                    result = probe_decorations(gap, order_from_covers(w.n, w.covers), probe_limit)
                    probes.append({"base": describe(w), "violates": r["violates"], **result})
                    if result["found"]:
                        break
                if any(p["found"] for p in probes):
                    break
        near_misses = []
        for literal in gap:
            rest = [l for l in gap if l != literal]
            c, v = literal_mask(rest)
            hits = sorted((p for p in seen if p & c == v), key=lambda p: (best[p].n, best[p].label))
            near_misses.append({
                "dropped": literal, "witness_count": len(hits),
                "smallest": describe(best[hits[0]]) if hits else None,
            })
        for r in repair_sets:
            del r["_bases"]
        rules = [j for j in short if all(extends(p, j) for p in comps)]
        report.append({
            "index": i + 1,
            "literals": gap,
            "allowed_completions": len(comps),
            "nearest_witnesses": nearest,
            "repair_size": size,
            "repair_sets": repair_sets,
            "classification": summarize_classes([r["class"] for r in repair_sets]),
            "unwitnessed_through": catalogue_points,
            "near_misses": near_misses,
            "excluded_by_conjectured_rules": [j + 1 for j in rules],
            **({"decoration_probes": probes} if probe_limit else {}),
        })

    conjectures = []
    for j in short:
        gap = gaps[j]
        care, value = masks[j]
        support = []
        for literal in gap:
            rest = [l for l in gap if l != literal]
            c, v = literal_mask(rest)
            hits = [p for p in seen if p & c == v]
            support.append({"premises": rest, "conclusion": negate(literal), "witness_count": len(hits)})
        conjectures.append({
            "gap": j + 1,
            "clause": [negate(l) for l in gap],
            "allowed_projections_excluded": len(completions[j]),
            "would_settle_gaps": [r["index"] for r in report if j + 1 in r["excluded_by_conjectured_rules"]],
            "support": support,
        })
    return {
        "properties": list(PROPS),
        "allowed_complete_projections": len(allowed),
        "witnessed_complete_projections": len(seen),
        "witnessed_projections_outside_theory": len(outside),
        "catalogue_exhaustive_through": catalogue_points,
        "core_invariance": {p: {"class": k, "reason": r,
                                "passes_to_core": PASSES_TO_CORE.get(p, (None,))[0]}
                            for p, (k, r) in CORE_INVARIANCE.items()},
        "gaps": report,
        "conjectured_rules": conjectures,
    }


def negate(literal: str) -> str:
    return literal[1:] if literal.startswith("~") else "~" + literal


# ---------------------------------------------------------------- beat-point check

def relabel(lower: Sequence[int]) -> Order:
    """Relabel a reflexive, transitive order along a linear extension."""
    n = len(lower)
    perm = sorted(range(n), key=lambda i: lower[i].bit_count())
    new = {old: k for k, old in enumerate(perm)}
    return tuple(sum(1 << new[i] for i in bits(lower[old])) for old in perm)


def dual(order: Order) -> Order:
    return relabel(upper_sets(order))


def up_closed_subsets(points: int, up: Order) -> Iterator[int]:
    """Every subset of `points` closed upwards within `points`."""
    def grow(remaining: int, chosen: int) -> Iterator[int]:
        if not remaining:
            yield chosen
            return
        point = remaining.bit_length() - 1  # labels follow a linear extension: take a maximal one
        bit = 1 << point
        rest = remaining ^ bit
        yield from grow(rest, chosen)          # leave it out
        if up[point] & points & ~bit & ~chosen == 0:
            yield from grow(rest, chosen | bit)  # include it once its upper points are included

    # Processing from the top down makes "upper points already chosen" the right test.
    yield from grow(points, 0)


def lower_beat_extensions(order: Order, copies: int = 1) -> Iterator[Order]:
    """Add x whose strict lower set is the principal lower set of some y.

    With several copies, the new points are pairwise incomparable twins,
    each of them a beat point, so the core is unchanged.
    """
    n = len(order)
    up = upper_sets(order)
    for y in range(n):
        above = up[y] ^ (1 << y)
        for chosen in up_closed_subsets(above, up):
            lower = list(order) + [order[y] | 1 << (n + k) for k in range(copies)]
            for z in bits(chosen):
                for k in range(copies):
                    lower[z] |= lower[n + k]
            yield relabel(lower)


def beat_extensions(order: Order, copies: int = 1) -> Iterator[Order]:
    """Every way of adding one beat point (or `copies` twin beat points)."""
    yield from lower_beat_extensions(order, copies)
    for extension in lower_beat_extensions(dual(order), copies):
        yield dual(extension)


def probe_decorations(gap: Sequence[str], order: Order, limit: int) -> dict | None:
    """Look for one, two or three twin beat points that make `order` satisfy the gap.

    Beat points keep every coordinate of `CORE_INVARIANT` (finite_poset_search),
    so those literals are checked once on the base; each extension is then
    evaluated only on the decoration coordinates (`decoration_values`, no
    homology and no search for fixed-point-free maps), which is what made the
    earlier full evaluation of every extension too slow.
    """
    inherited = [lit for lit in gap if lit.removeprefix("~") in CORE_INVARIANT]
    local = [lit for lit in gap if lit not in inherited]
    if inherited:
        base = evaluate(order, has_fixed_point_free_map=sat_fixed_point_free_map)
        if not satisfies(inherited, base):
            return {"found": False, "tried": 0, "blocked_by_core_invariant": inherited}
    needs_automorphisms = any(lit.removeprefix("~") in AUTOMORPHISM_COORDINATES for lit in local)
    tried = 0
    for copies in (1, 2, 3):
        for extension in beat_extensions(order, copies):
            if tried >= limit:
                return {"found": False, "tried": tried}
            tried += 1
            values = decoration_values(extension, with_automorphisms=needs_automorphisms)
            if satisfies(local, values):
                return {"found": True, "tried": tried, "copies": copies, "n": len(extension),
                        "covers": covers_of(extension)}
    return {"found": False, "tried": tried, "exhausted": True}


AUTOMORPHISM_COORDINATES = ("rigid", "abelian-homeomorphism-group", "homeomorphism-fixed-point-property")


def beat_check(max_points: int) -> dict:
    """Compare each projected value before and after adding one beat point.

    Every pair (P, x) with x a beat point of P and at most `max_points`
    points arises by adding x to P - x, so this covers removal as well.
    `gained` counts pairs where the value is true only after adding the
    point and `lost` pairs where it is true only before.
    """
    gained = {p: 0 for p in PROPS}
    lost = {p: 0 for p in PROPS}
    examples: dict[str, dict] = {}
    pairs = 0
    for layer in posets_by_size(max_points - 1):
        for order in layer:
            before = evaluate(order)
            for extension in beat_extensions(order):
                after = evaluate(extension)
                pairs += 1
                for p in PROPS:
                    if before[p] != after[p]:
                        (gained if after[p] else lost)[p] += 1
                        examples.setdefault(p, {"before": covers_of(order), "after": covers_of(extension)})
    unchanged = {p for p in PROPS if not gained[p] and not lost[p]}
    disagreements = [p for p in PROPS if (CORE_INVARIANCE[p][0] == "invariant") != (p in unchanged)]
    for p, (value, _) in PASSES_TO_CORE.items():
        # A value passing to the core is never gained without already holding before.
        if (value is True and gained[p]) or (value is False and lost[p]):
            disagreements.append(p)
    return {"max_points": max_points, "pairs": pairs, "gained": gained, "lost": lost,
            "first_examples": examples, "disagreements_with_table": disagreements}


# ---------------------------------------------------------------- output

def text_report(document: dict) -> str:
    out = [
        f"Allowed complete projections: {document['allowed_complete_projections']}",
        f"Witnessed: {document['witnessed_complete_projections']}"
        + (f" ({document['witnessed_projections_outside_theory']} witnessed projections outside the theory)"
           if document["witnessed_projections_outside_theory"] else ""),
        f"Minimal gaps: {len(document['gaps'])}",
    ]
    if document["catalogue_exhaustive_through"] is not None:
        out.append(f"Exhaustive catalogue: no gap is witnessed by a poset with at most "
                   f"{document['catalogue_exhaustive_through']} points")
    counts: dict[str, int] = {}
    for gap in document["gaps"]:
        counts[gap["classification"]] = counts.get(gap["classification"], 0) + 1
    out.append("Classification: " + ", ".join(f"{k} {v}" for k, v in sorted(counts.items())))
    for gap in document["gaps"]:
        out.append("")
        out.append(f"Gap {gap['index']}: {', '.join(gap['literals'])}")
        out.append(f"  allowed completions: {gap['allowed_completions']}; classification: "
                   f"{gap['classification']}")
        for r in gap["repair_sets"]:
            names = "; ".join(
                f"{w['label']} ({w['n']} pts, {w['source']}"
                + (f", core {w['core_points']} pts" if "core_points" in w else "")
                + (f", core fails {', '.join(w['blocked_by_core'])}" if w.get("blocked_by_core") else "")
                + ")" for w in r["witnesses"])
            out.append(f"  repair {{{', '.join(r['violates'])}}} [{r['class']}]: "
                       f"{r['witness_count']} witnessed projection(s), e.g. {names}")
        for c in gap["nearest_witnesses"]:
            best = c["nearest"][0]
            out.append(f"  completion at distance {c['distance']} ({c['count']} nearest): "
                       f"{best['label']} ({best['n']} pts) needs {', '.join(best['needs'])}")
        misses = ", ".join(f"drop {m['dropped']}: {m['witness_count']}" for m in gap["near_misses"])
        out.append(f"  near misses (witnessed projections): {misses}")
        for probe in gap.get("decoration_probes", ()):
            base = probe["base"]
            if probe["found"]:
                out.append(f"  decoration found: {base['label']} + {probe['copies']} beat point(s) "
                           f"-> {probe['n']} points, after {probe['tried']} tries")
            else:
                out.append(f"  no decoration of {base['label']} by up to three twin beat points in "
                           f"{probe['tried']} tries" + (" (all tried)" if probe.get("exhausted") else ""))
        if gap["excluded_by_conjectured_rules"]:
            out.append(f"  would follow from conjectured rule(s) of gap(s) "
                       f"{gap['excluded_by_conjectured_rules']}")
    if document["conjectured_rules"]:
        out.append("")
        out.append("Conjectured rules (unproved; checked only against the computed witnesses):")
        for c in document["conjectured_rules"]:
            support = "; ".join(f"{', '.join(s['premises'])} -> {s['conclusion']} "
                                f"({s['witness_count']} witnessed)" for s in c["support"])
            out.append(f"  {' or '.join(c['clause'])}: settles gaps {c['would_settle_gaps']}; "
                       f"excludes {c['allowed_projections_excluded']} allowed projection(s); {support}")
    if "beat_check" in document:
        check = document["beat_check"]
        out.append("")
        out.append(f"Beat-point check through {check['max_points']} points ({check['pairs']} pairs):")
        out.append("  unchanged: " + ", ".join(p for p, n in check["changes"].items() if n == 0))
        out.append("  disagreements with the table: " + (", ".join(check["disagreements_with_table"])
                                                         or "none"))
    return "\n".join(out) + "\n"


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--frontier", type=Path, required=True,
                        help="frontier report from finite_poset_frontier.py with complete candidates")
    parser.add_argument("--catalogue", type=Path,
                        help="exhaustive output of finite_poset_search.py (gives the size bound)")
    parser.add_argument("--known", type=Path, nargs="*", default=[],
                        help="further reports whose `witnesses` are known")
    parser.add_argument("--forbid", action="append", default=[], metavar="LITERALS",
                        help="comma-separated literals no allowed profile may satisfy (repeatable)")
    parser.add_argument("--gaps", type=Path,
                        help="JSON list of gaps, or a report with minimal_unwitnessed_assignments "
                             "(default: recompute)")
    parser.add_argument("--properties", choices=("projected", "full"), default="projected",
                        help="diagnose over the 23 projected coordinates (default) or all 32")
    parser.add_argument("--max-rule-literals", type=int, default=4)
    parser.add_argument("--representatives", type=int, default=3)
    parser.add_argument("--probe-decorations", type=int, default=0, metavar="LIMIT",
                        help="try up to LIMIT extensions of each decoration witness by one, two or "
                             "three twin beat points (default 0: off)")
    parser.add_argument("--probe-max-points", type=int, default=40,
                        help="only probe witnesses with at most this many points")
    parser.add_argument("--beat-check", type=int, metavar="N",
                        help="test the core-invariance table on posets with at most N points")
    parser.add_argument("--format", choices=("text", "json"), default="text")
    parser.add_argument("--output", "-o", type=Path, help="write here instead of stdout")
    args = parser.parse_args()

    use_properties(PROPERTIES if args.properties == "full" else PROJECTED)
    documents = []
    catalogue_points = None
    if args.catalogue:
        catalogue = json.loads(args.catalogue.read_text())
        catalogue_points = catalogue["max_points"]
        documents.append((args.catalogue.stem, catalogue))
    documents.extend((path.stem, json.loads(path.read_text())) for path in args.known)
    witnesses = read_witnesses(documents, args.catalogue.stem if args.catalogue else None)
    allowed = allowed_projections(json.loads(args.frontier.read_text()),
                                  [lits.split(",") for lits in args.forbid])
    gaps = None
    if args.gaps:
        loaded = json.loads(args.gaps.read_text())
        if isinstance(loaded, dict):
            loaded = loaded.get("minimal_unwitnessed_assignments") or \
                loaded["coverage"]["minimal_unwitnessed_assignments"]
        gaps = loaded
    document = diagnose(allowed, witnesses, gaps, catalogue_points=catalogue_points,
                        max_rule_literals=args.max_rule_literals, representatives=args.representatives,
                        probe_limit=args.probe_decorations, probe_max_points=args.probe_max_points)
    if args.beat_check is not None:
        start = time.perf_counter()
        document["beat_check"] = beat_check(args.beat_check)
        print(f"beat check: {time.perf_counter() - start:.1f} s", file=sys.stderr)
    text = json.dumps(document, indent=2) + "\n" if args.format == "json" else text_report(document)
    if args.output:
        args.output.write_text(text, encoding="utf-8")
    else:
        print(text, end="")


if __name__ == "__main__":
    main()
