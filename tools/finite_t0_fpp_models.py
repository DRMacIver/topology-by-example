"""Finite T₀ models with the fixed-point property for the 32-property finite-space study.

A finite T₀ space is a finite poset (open sets are upper sets), and its continuous self-maps are
the order-preserving maps, so the fixed-point property (FPP) is the order-theoretic one. This
tool builds base models for the rows of the 32-property audit that need the FPP together with
nontrivial homotopy (rows "FPP model of a non-rationally-acyclic connected type" of
`work/finite-poset-study/full32_classes.py`), evaluates them with the study's evaluator
(`finite_poset_search.evaluate` and `finite_poset_constructions.full_row`), and decorates them by
beat points with `finite_poset_decorate.py` to reach the remaining coordinate patterns.

Why the models have the FPP (paper arguments; the evaluator recomputes the property every time):

* An acyclic, indeed a rationally acyclic, finite poset has the FPP (Baclawski and Björner's
  Lefschetz theorem for posets; Lean `Slices/FiniteT0/Lefschetz*`). The presentation complex of
  the binary icosahedral group ⟨r, s | r² = s³ = (s⁻¹r)⁵⟩ is acyclic, so its finite model has it.
* A one-point union of two posets has the FPP exactly when both pieces have it (Lean:
  `orderFixedPointProperty_wedge_iff`).
* The non-Hausdorff suspension of an FPP poset has the FPP (Lean:
  `Suspension.orderFixedPointProperty`), so S(C) and S(S(C)) have it, C the 14-point circle
  model (Barmak, arXiv:1307.1722, Lemma 10).
* A product of two finite posets with the FPP has the FPP. This is a published theorem (Roddy,
  Order 11, 1994) that we have not checked against the source; here it is only the reason the
  product models were tried, and the evaluator decides the property itself.

The evaluator's fixed-point test is a SAT search for a fixed-point-free order-preserving map.
`fast_fixed_point_free_map` encodes the same problem with monotonicity imposed on covering
pairs only (equivalent, since order-preserving on covers implies order-preserving) and clauses
built with bit masks; on the 182-point product model the encoding of
`finite_poset_constructions.sat_fixed_point_free_map` (all comparable pairs, clauses built point
by point) does not finish in minutes. `tests/test_finite_t0_fpp_models.py` checks that the two
agree on every poset with at most five points and on the study's constructions.

Usage, from the repository root (`W=work/finite-poset-study`):

    uv run tools/finite_t0_fpp_models.py bases -o $W/M4-bases.json
    uv run tools/finite_t0_fpp_models.py decorate --frontier $W/deco-frontier-final.json \\
        --bases $W/M4-bases.json -o $W/M4-decorations.json --seconds 600 --jobs 5
    uv run tools/finite_t0_fpp_models.py collect $W/M4-bases.json $W/M4-decorations.json \\
        --frontier $W/deco-frontier-final.json -o $W/M4-witnesses.json
    uv run tools/finite_t0_fpp_models.py verify $W/M4-witnesses.json

`decorate` runs `finite_poset_decorate.main` with its SAT test replaced by the fast one (the
decoration tool itself is unchanged). `collect` keeps one witness per profile among the
targeted rows; `verify` rebuilds every witness from its recipe and re-evaluates all 32
coordinates. Nothing here is certified in Lean.
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).parent))

import finite_poset_constructions as constructions  # noqa: E402
from finite_poset_constructions import build, full_row  # noqa: E402
from finite_poset_search import PROPERTIES, Order, bits, covers, evaluate, upper_sets  # noqa: E402

# ---------------------------------------------------------------- the fixed-point test


def fixed_point_free_clauses(sat, down: Order, up: Order) -> bool:
    """Add fixed-point-free map constraints, or return False if propagation emptied a domain.

    If x and f(x) are comparable, the iterates of x under f form a monotone sequence, which
    stops at a fixed point; so a fixed-point-free map sends every point to an incomparable
    point. Variables (x, y) say f(x) = y for y incomparable with x; each point has exactly one
    image; and for each covering pair w ⋖ x, f(w) = y forces f(x) ≥ y.
    """
    from pysat.card import CardEnc, EncType
    from finite_t0_certificates import Poset, Stats, incomparable_domains, propagate

    poset = Poset(down)
    domain = propagate(poset, incomparable_domains(poset), False, Stats(), stop=lambda ds: 0 in ds)
    if 0 in domain:
        return False
    var: dict[tuple[int, int], int] = {}
    for x, choices in enumerate(domain):
        for y in bits(choices):
            var[x, y] = len(var) + 1
    top = len(var)
    for x, choices in enumerate(domain):
        encoding = CardEnc.equals(lits=[var[x, y] for y in bits(choices)], bound=1,
                                  top_id=top, encoding=EncType.seqcounter)
        top = max(top, encoding.nv)
        sat.append_formula(encoding.clauses)
    for w, x in poset.edges:
        for y in bits(domain[w]):
            sat.add_clause([-var[w, y]] + [var[x, z] for z in bits(domain[x] & up[y])])
        for z in bits(domain[x]):
            sat.add_clause([-var[x, z]] + [var[w, y] for y in bits(domain[w] & down[z])])
    return True


def fast_fixed_point_free_map(down: Order, up: Order, seconds: float | None = None) -> bool:
    """Whether an order-preserving self-map without a fixed point exists, by SAT."""
    from pysat.solvers import Solver

    with Solver(name="cadical153") as sat:
        if not fixed_point_free_clauses(sat, down, up):
            return False
        if seconds is None:
            return sat.solve()
        import threading

        timer = threading.Timer(seconds, sat.interrupt)
        timer.start()
        try:
            result = sat.solve_limited(expect_interrupt=True)
        finally:
            timer.cancel()
        if result is None:
            raise TimeoutError("SAT search for a fixed-point-free map interrupted")
        return result


def product_fixed_point_free_map(a: Order, b: Order, seconds: float | None = None,
                                 model: bool = False):
    """Whether the product order A × B has a fixed-point-free order-preserving self-map, by SAT.

    A self-map of A × B is a pair of maps F: A × B → A and G: A × B → B, and it is
    order-preserving exactly when both are. One-hot variables give F(p) and G(p) for each point
    p = (s, t); monotonicity is imposed along the covering pairs of the product, which change one
    coordinate; and, as in `fast_fixed_point_free_map`, f(p) must be incomparable with p: not
    (F(p) ≥ s and G(p) ≥ t), and not (F(p) ≤ s and G(p) ≤ t). Points are numbered
    `i * len(b) + j`, as in `finite_poset_constructions.product_posets`. With `model`, returns
    the map (a tuple of point numbers) or None.
    """
    from pysat.card import CardEnc, EncType
    from pysat.solvers import Solver

    n, m = len(a), len(b)
    up_a, up_b = upper_sets(a), upper_sets(b)
    cov_a, cov_b = covers(a), covers(b)
    points = [(i, j) for i in range(n) for j in range(m)]
    fv = {(p, x): k for k, (p, x) in enumerate(((p, x) for p in points for x in range(n)), 1)}
    gv = {(p, y): k for k, (p, y) in enumerate(((p, y) for p in points for y in range(m)), len(fv) + 1)}
    top = len(fv) + len(gv)
    with Solver(name="cadical153") as sat:
        for p in points:
            for lits in ([fv[p, x] for x in range(n)], [gv[p, y] for y in range(m)]):
                enc = CardEnc.equals(lits=lits, bound=1, top_id=top, encoding=EncType.seqcounter)
                top = max(top, enc.nv)
                for clause in enc.clauses:
                    sat.add_clause(clause)
            i, j = p
            for x in bits(up_a[i]):
                for y in bits(up_b[j]):
                    sat.add_clause([-fv[p, x], -gv[p, y]])
            for x in bits(a[i]):
                for y in bits(b[j]):
                    sat.add_clause([-fv[p, x], -gv[p, y]])
        pairs = [((i, j), (k, j)) for i, k in cov_a for j in range(m)]
        pairs += [((i, j), (i, k)) for j, k in cov_b for i in range(n)]
        for p, q in pairs:
            for x in range(n):
                sat.add_clause([-fv[p, x]] + [fv[q, z] for z in bits(up_a[x])])
            for y in range(m):
                sat.add_clause([-gv[p, y]] + [gv[q, z] for z in bits(up_b[y])])
        if seconds is None:
            result = sat.solve()
        else:
            import threading

            timer = threading.Timer(seconds, sat.interrupt)
            timer.start()
            try:
                result = sat.solve_limited(expect_interrupt=True)
            finally:
                timer.cancel()
            if result is None:
                raise TimeoutError("SAT search for a fixed-point-free map interrupted")
        if not model:
            return result
        if not result:
            return None
        true = {v for v in sat.get_model() if v > 0}
        image = []
        for p in points:
            x = next(x for x in range(n) if fv[p, x] in true)
            y = next(y for y in range(m) if gv[p, y] in true)
            image.append(x * m + y)
        return tuple(image)


# Operators that add or delete beat points, or reverse the order. A finite poset has the FPP
# exactly when it does after deleting a beat point (Lean `orderFixedPointProperty_erase_iff`,
# `Slices/FiniteT0/Beat.lean`), and a poset and its opposite have the same order-preserving maps.
FPP_INVARIANT_OPS = ("beat-extension", "add-beat-points", "add-maximal-points", "semiregularise", "dual")


def _contains_product(term) -> bool:
    if isinstance(term, str):
        return False
    if term.get("op") == "product":
        return True
    of = term.get("of")
    if isinstance(of, list):
        return any(_contains_product(t) for t in of)
    return of is not None and _contains_product(of)


def structured_fixed_point_free_map(term, seconds: float | None = None) -> bool:
    """Whether the poset built from `term` has a fixed-point-free order-preserving map.

    Terms without a product are decided by `fast_fixed_point_free_map` on the whole poset. A
    product is decided by `product_fixed_point_free_map` on its factors. Above a product the
    recipe is followed: through beat-point operators and the dual (see `FPP_INVARIANT_OPS`), and
    through a one-point union, which has the FPP exactly when every piece has it (Lean
    `orderFixedPointProperty_wedge_iff`, `Wip/FiniteT0FullFixedPoint.lean`).
    """
    if not _contains_product(term):
        order = build(term)
        return fast_fixed_point_free_map(order, upper_sets(order), seconds=seconds)
    op = term["op"]
    if op in FPP_INVARIANT_OPS:
        return structured_fixed_point_free_map(term["of"], seconds)
    if op == "wedge":
        return any(structured_fixed_point_free_map(t, seconds) for t in term["of"])
    if op == "product":
        *head, last = term["of"]
        left = build(head[0] if len(head) == 1 else {"op": "product", "of": head})
        return product_fixed_point_free_map(left, build(last), seconds=seconds)
    order = build(term)
    return fast_fixed_point_free_map(order, upper_sets(order), seconds=seconds)


def fixed_point_free_map_model(down: Order) -> tuple[int, ...] | None:
    """An explicit fixed-point-free order-preserving map, or None (used by the tests)."""
    from pysat.card import CardEnc, EncType
    from pysat.solvers import Solver

    up = upper_sets(down)
    n = len(down)
    whole = (1 << n) - 1
    domain = [whole ^ (down[x] | up[x]) for x in range(n)]
    if any(d == 0 for d in domain):
        return None
    var = {}
    for x in range(n):
        for y in bits(domain[x]):
            var[x, y] = len(var) + 1
    top = len(var)
    with Solver(name="cadical153") as sat:
        for x in range(n):
            enc = CardEnc.equals(lits=[var[x, y] for y in bits(domain[x])], bound=1, top_id=top,
                                 encoding=EncType.seqcounter)
            top = max(top, enc.nv)
            for clause in enc.clauses:
                sat.add_clause(clause)
        for w, x in covers(down):
            for y in bits(domain[w]):
                sat.add_clause([-var[w, y]] + [var[x, z] for z in bits(domain[x] & up[y])])
        if not sat.solve():
            return None
        model = {v for v in sat.get_model() if v > 0}
        return tuple(next(y for y in bits(domain[x]) if var[x, y] in model) for x in range(n))


# ---------------------------------------------------------------- the base models

def _pres(name: str) -> dict:
    return {"op": "presentation", "name": name}


def _susp(term) -> dict:
    return {"op": "suspension", "of": term}


def _wedge(*terms) -> dict:
    return {"op": "wedge", "of": list(terms)}


def _product(*terms) -> dict:
    return {"op": "product", "of": list(terms)}


BINARY_ICOSAHEDRAL = _pres("binary-icosahedral")  # acyclic, π₁ the binary icosahedral group 2I
PROJECTIVE_PLANE = _pres("z2")                     # RP², rationally acyclic
S2_FPP = _susp("circle-model")                     # S², with the FPP
S3_FPP = _susp(_susp("circle-model"))              # S³, with the FPP
MOORE_Z2_2 = _susp(PROJECTIVE_PLANE)               # M(Z/2, 2), rationally acyclic
CIRCLE_TIMES_RP2 = _product("circle-model", PROJECTIVE_PLANE)  # π₁ = Z × Z/2

# Homotopy keys of the targeted rows, each with a base model. π₁(P(2I) ∨ P(2I)) = 2I ∗ 2I is
# perfect, infinite, nonabelian and has torsion.
MODELS: dict[str, dict] = {
    # perfect infinite π₁ with torsion, torsion in homology, χ ≠ 0 (χ = 2)
    "K1": {"term": _wedge(BINARY_ICOSAHEDRAL, BINARY_ICOSAHEDRAL, MOORE_Z2_2, S2_FPP),
           "type": "P(2I) ∨ P(2I) ∨ M(Z/2,2) ∨ S²"},
    # the same with χ = 0
    "K2": {"term": _wedge(BINARY_ICOSAHEDRAL, BINARY_ICOSAHEDRAL, MOORE_Z2_2, S3_FPP),
           "type": "P(2I) ∨ P(2I) ∨ M(Z/2,2) ∨ S³"},
    # perfect infinite π₁ with torsion, torsion-free homology, χ ≠ 0 (χ = 2)
    "K3": {"term": _wedge(BINARY_ICOSAHEDRAL, BINARY_ICOSAHEDRAL, S2_FPP),
           "type": "P(2I) ∨ P(2I) ∨ S²"},
    # π₁ = Z × Z/2 (abelian, infinite, with torsion), χ ≠ 0 (χ = 1)
    "K4": {"term": _wedge(CIRCLE_TIMES_RP2, S2_FPP), "type": "(S¹ × RP²) ∨ S²"},
    # the same with χ = 0
    "K5": {"term": CIRCLE_TIMES_RP2, "type": "S¹ × RP²"},
}


def evaluate_term(term, *, seconds: float | None = None) -> dict:
    """All 32 coordinates of a term (evaluator with the fast SAT test, then `full_row`)."""
    order = build(term)
    computed = evaluate(order, has_fixed_point_free_map=lambda d, u:
                        structured_fixed_point_free_map(term, seconds=seconds))
    row = full_row(term, order, computed)
    return {"n": len(order), "covers": covers(order), "values": row["values"], "recipe": term,
            "source": row["source"], "undecided": row["undecided"],
            "euler_characteristic": row["euler_characteristic"], "homotopy": row["components"],
            "transfer_rules": row["rules"]}


def base_report() -> dict:
    out = []
    for name, model in MODELS.items():
        start = time.monotonic()
        w = evaluate_term(model["term"])
        w["name"] = f"M4:{name}"
        w["type"] = model["type"]
        w["seconds"] = round(time.monotonic() - start, 1)
        print(f"{name} ({model['type']}): {w['n']} points, {w['seconds']} s, undecided {w['undecided']}",
              file=sys.stderr, flush=True)
        out.append(w)
    return {"properties": list(PROPERTIES), "note": "M4 base models (tools/finite_t0_fpp_models.py)",
            "witnesses": out}


# ---------------------------------------------------------------- frontier rows

HOMOTOPY = ("empty", "connected", "h-space", "fixed-point-property", "simply-connected", "aspherical",
            "abelian-fundamental-group", "finite-fundamental-group", "torsion-free-fundamental-group",
            "acyclic", "rationally-acyclic", "torsion-free-homology", "trivial-first-homology",
            "euler-characteristic-zero")


def target_rows(frontier: dict) -> list[dict]:
    """The unwitnessed rows that are connected, have the FPP and are not rationally acyclic.

    This is the class "FPP model of a non-rationally-acyclic connected type" of
    `full32_classes.py`: rows whose homotopy key no witness has, outside the Kan–Thurston class.
    """
    props = frontier["properties"]
    rows = {s: [dict(zip(props, (c == "1" for c in r))) for r in v]
            for s, v in frontier["candidate_profiles"].items()}
    witnessed = rows.pop("witnessed", [])
    seen = {tuple(r[h] for h in HOMOTOPY) for r in witnessed}
    out = []
    for status in rows.values():
        for r in status:
            if tuple(r[h] for h in HOMOTOPY) in seen:
                continue
            if r["aspherical"] and not r["abelian-fundamental-group"] and (
                    r["trivial-first-homology"] or not r["torsion-free-homology"] or r["rationally-acyclic"]):
                continue
            if r["connected"] and r["fixed-point-property"] and not r["rationally-acyclic"]:
                out.append(r)
    return out


def collect(paths: list[Path], frontier: dict) -> dict:
    targets = {tuple(r[p] for p in PROPERTIES) for r in target_rows(frontier)}
    found: dict[tuple, dict] = {}
    for path in paths:
        for w in json.loads(path.read_text())["witnesses"]:
            key = tuple(w["values"][p] for p in PROPERTIES)
            if key in targets and (key not in found or w["n"] < found[key]["n"]):
                found[key] = w
    return {"properties": list(PROPERTIES),
            "note": "parcel M4: FPP models and their beat-point decorations; each rebuilt from its "
                    "recipe and evaluated (full_row, fast SAT fixed-point test)",
            "targets": len(targets), "witnessed": len(found),
            "unwitnessed": ["".join("1" if v else "0" for v in key) for key in sorted(targets - set(found))],
            "witnesses": list(found.values())}


def verify(path: Path, seconds: float | None = None) -> list[str]:
    """Rebuild each witness and compare all 32 coordinates; returns the failures."""
    failures = []
    for w in json.loads(path.read_text())["witnesses"]:
        got = evaluate_term(w["recipe"], seconds=seconds)
        if got["undecided"] or got["values"] != w["values"] or got["n"] != int(w["n"]):
            failures.append(w["name"])
        print(f"{w['name']}: {'ok' if w['name'] not in failures else 'FAIL'}", file=sys.stderr, flush=True)
    return failures


def decorate_verify(state, target: dict, seconds: float = 120.0) -> dict | None:
    """`finite_poset_decorate.verify` with the fixed-point test of `evaluate_term`."""
    recipe = state.recipe()
    w = evaluate_term(recipe, seconds=seconds)
    if w["undecided"] or any(w["values"][p] != target[p] for p in PROPERTIES):
        return None
    return {"name": f"deco:{state.base}+{len(state.steps)}", "n": w["n"], "covers": w["covers"],
            "values": w["values"], "recipe": recipe, "source": w["source"],
            "homotopy": w["homotopy"], "transfer_rules": w["transfer_rules"]}


def small_models(max_points: int, log=None) -> dict:
    """Exhaustively, the connected cores with at most `max_points` points that have the FPP.

    The FPP and every homotopy coordinate pass between a finite T₀ space and its beat-point
    core, so only cores (posets without beat points) are examined. For each size: the number of
    connected cores, of those with the FPP, of those with the FPP that are not rationally
    acyclic, and of those with the FPP whose fundamental group is not known to be trivial; the
    last are listed by their covers.
    """
    from finite_poset_search import (beat_core, component_invariants, connected_components,
                                     find_fixed_point_free_map, posets_by_size)

    out = {"max_points": max_points, "sizes": {}, "fpp_not_rationally_acyclic": [],
           "fpp_not_simply_connected": []}
    for layer in posets_by_size(max_points):
        if not layer or not layer[0]:
            continue
        n = len(layer[0])
        whole = (1 << n) - 1
        counts = {"posets": len(layer), "connected_cores": 0, "fpp": 0, "fpp_not_rationally_acyclic": 0,
                  "fpp_not_simply_connected": 0}
        for down in layer:
            up = upper_sets(down)
            adjacency = tuple(lo | hi for lo, hi in zip(down, up, strict=True))
            if next(connected_components(adjacency, whole)) != whole:
                continue
            if beat_core(whole, down, up) != whole:
                continue
            counts["connected_cores"] += 1
            if n > 1 and find_fixed_point_free_map(down, up) is not None:
                continue
            counts["fpp"] += 1
            inv = component_invariants(whole, down)
            if any(inv.betti[1:]):
                counts["fpp_not_rationally_acyclic"] += 1
                out["fpp_not_rationally_acyclic"].append(covers(down))
            if inv.simply_connected is not True:
                counts["fpp_not_simply_connected"] += 1
                out["fpp_not_simply_connected"].append(
                    {"covers": covers(down), "betti": inv.betti, "torsion": inv.torsion,
                     "simply_connected": inv.simply_connected})
        out["sizes"][n] = counts
        if log:
            log(f"{n}: {counts}")
    return out


# An eleven-point finite model of the circle with the FPP, found by `random_search`: an
# eight-point circle (minimal points 0-3, points 4-7 above two each) and three maximal points
# above three of the four points 4-7 each. Lean: `Wip/FiniteT0FullFPPModelsCircle.lean`.
CIRCLE_ELEVEN_COVERS = [[0, 4], [2, 4], [0, 5], [3, 5], [1, 6], [2, 6], [1, 7], [3, 7], [4, 8], [5, 8],
                        [6, 8], [4, 9], [5, 9], [7, 9], [4, 10], [6, 10], [7, 10]]


def random_search(seconds: float, seed: int, smallest: int, largest: int, log=None) -> list[dict]:
    """Random posets with three or four levels; keep connected cores with H₁ ≠ 0 and the FPP.

    Each level is a random block of points; a point above the first level lies above the
    downward closure of two to four random points of the level below.
    """
    import random

    from finite_poset_search import beat_core, component_invariants, connected_components

    rng = random.Random(seed)
    deadline = time.monotonic() + seconds
    found, seen = [], set()
    while time.monotonic() < deadline:
        n = rng.randint(smallest, largest)
        levels = rng.choice([3, 3, 4])
        cuts = sorted(rng.sample(range(1, n), levels - 1))
        down: list[int] = []
        previous: list[int] = []
        for a, b in zip([0, *cuts], [*cuts, n], strict=True):
            current = list(range(a, b))
            for x in current:
                row = 1 << x
                if previous:
                    k = rng.randint(2, min(4, len(previous))) if len(previous) >= 2 else 1
                    for y in rng.sample(previous, k):
                        row |= down[y]
                down.append(row)
            previous = current
        order = tuple(down)
        whole = (1 << n) - 1
        up = upper_sets(order)
        adjacency = tuple(lo | hi for lo, hi in zip(order, up, strict=True))
        if next(connected_components(adjacency, whole)) != whole or beat_core(whole, order, up) != whole:
            continue
        invariants = component_invariants(whole, order)
        if len(invariants.betti) < 2 or not invariants.betti[1]:
            continue
        if fast_fixed_point_free_map(order, up) or order in seen:
            continue
        seen.add(order)
        found.append({"n": n, "covers": covers(order), "betti": invariants.betti,
                      "simply_connected": invariants.simply_connected})
        if log:
            log(f"found {n} points: {covers(order)}")
    return found


def run_decorate(argv: list[str]) -> None:
    """`finite_poset_decorate.main` with the fixed-point tests of this tool substituted.

    Only module attributes are replaced at run time; the decoration tool itself is unchanged.
    """
    import multiprocessing

    import finite_poset_decorate

    # Workers must inherit the substitutions below, so they are forked, not spawned.
    multiprocessing.set_start_method("fork", force=True)
    finite_poset_decorate.sat_fixed_point_free_map = fast_fixed_point_free_map
    finite_poset_decorate.verify = decorate_verify
    constructions.sat_fixed_point_free_map = fast_fixed_point_free_map
    sys.argv = ["finite_poset_decorate.py", *argv]
    finite_poset_decorate.main()


def main() -> None:
    if len(sys.argv) > 1 and sys.argv[1] == "decorate":
        run_decorate(sys.argv[2:])
        return
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    sub = parser.add_subparsers(dest="command", required=True)
    b = sub.add_parser("bases", help="evaluate the base models")
    b.add_argument("-o", "--output", type=Path, required=True)
    c = sub.add_parser("collect", help="one witness per targeted profile")
    c.add_argument("inputs", type=Path, nargs="+")
    c.add_argument("--frontier", type=Path, required=True)
    c.add_argument("-o", "--output", type=Path, required=True)
    v = sub.add_parser("verify", help="rebuild and re-evaluate every witness")
    v.add_argument("input", type=Path)
    t = sub.add_parser("targets", help="list the targeted rows of a frontier report")
    t.add_argument("frontier", type=Path)
    sub.add_parser("decorate", help="run finite_poset_decorate.py with the fast SAT test")
    rs = sub.add_parser("random", help="random search for FPP cores with nonzero first Betti number")
    rs.add_argument("--seconds", type=float, default=600.0)
    rs.add_argument("--seed", type=int, default=0)
    rs.add_argument("--points", type=int, nargs=2, default=(11, 13), metavar=("MIN", "MAX"))
    rs.add_argument("-o", "--output", type=Path, required=True)
    sm = sub.add_parser("small", help="exhaustive census of small connected cores with the FPP")
    sm.add_argument("max_points", type=int)
    sm.add_argument("-o", "--output", type=Path, required=True)
    args = parser.parse_args()
    if args.command == "bases":
        args.output.write_text(json.dumps(base_report(), indent=1) + "\n", encoding="utf-8")
    elif args.command == "collect":
        report = collect(args.inputs, json.loads(args.frontier.read_text()))
        args.output.write_text(json.dumps(report, indent=1) + "\n", encoding="utf-8")
        print(f"{report['witnessed']} of {report['targets']} target rows witnessed", file=sys.stderr)
    elif args.command == "verify":
        failures = verify(args.input)
        print(f"{len(failures)} failures", file=sys.stderr)
        sys.exit(1 if failures else 0)
    elif args.command == "random":
        found = random_search(args.seconds, args.seed, *args.points,
                              log=lambda m: print(m, file=sys.stderr, flush=True))
        args.output.write_text(json.dumps({"found": found}, indent=1) + "\n", encoding="utf-8")
    elif args.command == "small":
        report = small_models(args.max_points, log=lambda m: print(m, file=sys.stderr, flush=True))
        args.output.write_text(json.dumps(report, indent=1) + "\n", encoding="utf-8")
    elif args.command == "targets":
        rows = target_rows(json.loads(args.frontier.read_text()))
        for r in rows:
            print(" ".join(p for p in PROPERTIES if r[p]))
        print(f"{len(rows)} rows", file=sys.stderr)


if __name__ == "__main__":
    main()
