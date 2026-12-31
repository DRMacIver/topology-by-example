"""Count the profiles available to finite sums of generic spaces and CoreCube grids.

Use the 273-property checkouts in generic-sums.md. Run with pyganak 2.12.0.
The default calculation uses the entire alphabet on every positive finite sum
of these two families. With --pool also allow other summands in a sum containing
a grid, using the finite-sum projection of local_sums.py for that extra count.
"""

from __future__ import annotations

import argparse
from dataclasses import replace
from itertools import product
from math import log2

from local_attachments import (
    CLAUSES, FIXED, HISTORY, ROOT, UNITS, forced_sum_signs, grid_clauses, threshold,
)
from local_sums import GROUP, euler_columns, grid_generators, refined_counts, supplier_rows
from local_suppliers import rebuild_pool
from pysat.solvers import Solver

from topology_by_example import finite_sums as fs
from topology_by_example import sum_witnesses as sw
from topology_by_example.connected_images import connected_images
from topology_by_example.content import load_content
from topology_by_example.scoring import SnapshotMeasurement, load_bounds_history

GENERIC = ["t0", "has-generic-point"]
LOCAL = ["locally-contractible"]
WEAK = ["weakly-locally-contractible"]


def fixed(t, laws, units, clauses):
    """Signs common to a class, on the 222 ordinary sum laws."""
    cnf = [*t.zfc_clauses, *t.ambient_units(units), *grid_clauses(t, clauses)]

    def run(solver):
        with Solver(name=solver, bootstrap_with=cnf) as s:
            assert s.solve()
            return {p: b for p in laws for b in (False, True)
                    if not s.solve(assumptions=[t.lit(p, not b)])}

    result = run("g4")
    assert result == run("m22")
    return result


def facts(x):
    return [("" if b else "~") + p for p, b in x.items()]


def check_induction(m, states):
    """Test all 16 ordered pairs against the binary sum clauses in the library.

    States 0 and 1 contain only generic summands. States 2 and 3 contain at
    least one grid. Even states have one summand. Odd states have at least two.
    The orbit condition is applied separately to the final count.
    """
    op = m.engine.operators["sum"]
    t = m.theory

    def shift(role, index):
        return [tuple(op.lit_for(role, abs(lit), lit > 0) for lit in clause)
                for clause in grid_clauses(t, states[index])]

    for engine in ("m22", "g4"):
        obligations = 0
        for a, b in product(range(4), repeat=2):
            cnf = [*op.clauses, *shift("arg1", a), *shift("arg2", b)]
            with Solver(name=engine, bootstrap_with=cnf) as check:
                assert check.solve(), (engine, a, b, "inconsistent inputs")
                output = 1 if max(a, b) < 2 else 3
                tests = shift("result", output)
                for clause, description in zip(tests, states[output], strict=True):
                    assert not check.solve(assumptions=[-q for q in clause]), (
                        engine, a, b, description,
                    )
                    obligations += 1
        print(engine, "all 16 combinations checked,", obligations, "clauses", flush=True)


def finite_sums(m, laws, show):
    """Count the four classes after checking their binary closure."""
    t = m.theory
    original = [*UNITS, *LOCAL]
    restrictions = ROOT + FIXED
    g = fixed(t, laws, GENERIC, ())
    h = fixed(t, laws, original, restrictions)
    assert len(g) == 37 and len(h) == 165
    common = {p: b for p, b in h.items() if b != laws[p] or g.get(p) == b}
    assert set(h) - set(common) == {"has-isolated-point"} and not h["has-isolated-point"]
    assert all(laws[p] for p in (
        "alpha-4", "countable-fan-tightness", "radial", "countable-pi-character",
        "cozero-complemented", "locally-injectively-path-connected",
    ))
    assert all(g[p] and not laws[p] for p in ("second-category", "h-space"))
    assert g["cozero-complemented"] and not laws["has-isolated-point"]

    # At least two terms, all of them generic.
    pure = ["~connected", *facts(g)]
    # At least two terms, at least one a grid.
    base = ["~connected", *facts(common)]
    always = ["~locally-injectively-path-connected cozero-complemented"]
    only = [
        "~has-isolated-point", *CLAUSES[:3],
        "~second-category ~locally-injectively-path-connected",
        "second-category ~cozero-complemented locally-injectively-path-connected",
    ]
    present = ["second-category", "h-space"]
    # Distribute the disjunction of the two sets of conditions into clauses.
    whole = [*always, *(p + " " + clause for p in present for clause in only)]
    check_induction(m, [GENERIC, pure, [*original, *restrictions], [*base, *whole]])

    # Use ProjectionGroupConnected.lean after putting one grid first.
    base.append("~finitely-many-orbits")

    def count(units, clauses=(), laver=False):
        extra = grid_clauses(t, clauses)
        if laver:
            extra.extend(t.conditional_clauses[("laver-principles",)])
        return t.count_zfc(m.all_ids, ambient=units, extra_clauses=extra)[0]

    for context in (False, True):
        proper = count(base, whole, context)
        grid_only = count(base, [*always, *only], context)
        mixed = count([*base, *present], always, context)
        overlap = count([*base, *present], [*always, *only], context)
        assert grid_only + mixed - overlap == proper
        print("Laver" if context else "ZFC", "proper sums", proper,
              "by inclusion-exclusion", grid_only, mixed, overlap, flush=True)
        if not context:
            for prop in ("t0", "lindelof", "has-isolated-point"):
                halves = [count([*base, s + prop], whole) for s in ("", "~")]
                assert prop in m.all_ids and sum(halves) == proper
                print("Partition", prop, *halves, flush=True)
        direct = count(original, restrictions, context)
        single = count(GENERIC, (), context)
        multi = count(pure, (), context)
        total = proper + direct + single + multi
        print("Four parts", proper, direct, single, multi, "total", total, flush=True)
        if not context:
            upper = total
            t0 = count([*base, "t0"], whole) + count([*original, "t0"], restrictions)
            show("Generic spaces and their sums", single + multi)
            show("All terms T0", t0 + single + multi)
            show("Both signs of T0 on the grids", total)
        else:
            show("Laver on the unconditional side", upper, total)
    return upper, total, facts(g)


def with_pool(m, laws, show, upper, unconditional, generic_signs, cross_check):
    """Permit arbitrary T0 generic summands as well as the recorded pool."""
    t = m.theory
    forced = forced_sum_signs(m)
    live = sorted(set(laws) - {p.removeprefix("~") for p in forced})
    assert len(live) == 75
    neutral = {p: laws[p] for p in live} | dict.fromkeys(GROUP, True)
    plain = [*forced, "~finitely-many-orbits"]
    # On the unconditional side we may test all inputs in the same
    # consistent context. Do not require that of the consistent profiles.
    laver = t.conditional_clauses[("laver-principles",)]
    contexts = []
    for name, extra_clauses in (("ZFC", ()), ("Laver", laver)):
        theory = replace(t, zfc_clauses=(*t.zfc_clauses, *extra_clauses))
        basic = theory.count_zfc(sorted(laws), ambient=plain)[0]
        generic = grid_generators(theory, neutral, GENERIC, ())
        contexts.append((name, theory, basic, generic))
        print(name, "basic count", basic, "generic masks including zero", len(generic), flush=True)

    def images(signs):
        sizes = [t.count_zfc(sorted(x.copied), ambient=signs)[0]
                 for x in connected_images(m.engine, m.all_ids, laws)]
        print("Images", sizes, sum(sizes), flush=True)
        return sum(sizes)

    extra = images(plain) + images(generic_signs)
    projection = sorted(set(laws) | {fs.EULER, fs.HFPP, *fs.GROUPS, *fs.GROUP_SIZES})
    assert len(projection) == 229
    pure = t.count_zfc(projection, ambient=generic_signs)[0]
    print("Generic sums on the projection", pure, flush=True)
    code, coded = rebuild_pool(m)
    homology, positive = supplier_rows(code, coded, live)
    del coded
    keep = euler_columns(m, code, live)
    print("Other summands", len(homology), len(positive), flush=True)

    for name, guards, direct_guards, restrictions in (
        ("Original", LOCAL, LOCAL, ROOT + FIXED),
        ("Weak", WEAK, WEAK, CLAUSES),
        ("T0", ["t0"], ["t0", *WEAK], CLAUSES),
        ("Enlarged", [], LOCAL, CLAUSES),
    ):
        sums, combined = [], []
        for context, theory, basic, generic in contexts:
            grid = grid_generators(theory, neutral, [*UNITS, *guards], restrictions)
            masks = grid | generic
            print(name, context, "grid masks", len(grid), "combined masks", len(masks), flush=True)
            group, euler = refined_counts(
                live, masks, homology, positive, keep, cross_check=cross_check,
            )
            n = 2 * (basic + group + 2 * euler)
            sums.append(n)
            print(name, context, "sums with both Euler signs", n, flush=True)
            direct = theory.count_zfc(m.all_ids, ambient=[*UNITS, *direct_guards],
                                      extra_clauses=grid_clauses(theory, restrictions))[0]
            single = theory.count_zfc(m.all_ids, ambient=GENERIC)[0]
            combined.append(direct + single + n + extra + pure)
        if name == "Original":
            # Charge every grid-containing sum on the projection again.
            show("Full finite sums plus the pool and images", upper + sums[0] + extra)
            show("With Laver on the unconditional side", upper + sums[0] + extra,
                 unconditional + sums[1] + extra)
        show(name + " with projected sums", *combined)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pool", action="store_true", help="Include outside suppliers.")
    parser.add_argument("--cross-check", action="store_true", help="Recount the pool matrices.")
    args = parser.parse_args()
    if args.cross_check and not args.pool:
        parser.error("--cross-check requires --pool")
    snap = load_bounds_history(HISTORY)[-1]
    bounds = snap.scoring_bounds
    z, c = bounds.l_zfc_eff, bounds.l_cons_eff
    print(snap.id, "lower counts", z, c, "target", threshold(z, c), flush=True)

    def show(label, cons, zfc=None):
        if zfc is None:
            zfc = cons
        bits = log2((z + zfc) * (c + cons) / (z * c)) / 2
        print(f"{label}    {zfc:,} unconditional, {cons:,} consistent, {bits:.7f} bits", flush=True)

    with SnapshotMeasurement(load_content()) as m:
        laws = fs.sum_laws(m.engine, m.all_ids)
        assert len(laws) == 222 and len(m.all_ids) == bounds.n_props == 273 and not snap.pending
        upper, unconditional, signs = finite_sums(m, laws, show)
        if args.pool:
            assert set(laws) == set(bounds.semilattice_keep) and sw.SMALL not in m.all_ids
            assert laws[fs.FG] and not set((*GROUP, fs.GROUPS[0], fs.HFPP, fs.EULER)) & laws.keys()
            with_pool(m, laws, show, upper, unconditional, signs, args.cross_check)


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
