"""Test the ordinary sums that contain a marked grid with local attachments.

Run from the 273-property checkout with
    uv run --with pyganak==2.12.0 python notes/full-cubes/local_sums.py
The calculation expands all suppliers and requires several GB of memory.
Use --check-suppliers at adcabeeff4 to also check the inputs for the
separate transfer experiment. The sum estimate is independent of those
proposed transfer laws and the completion certificate for attachments.
Use --cross-check to recount the three matrices for each family as Boolean formulas.
"""

from __future__ import annotations

import argparse
from math import log2
from operator import itemgetter

from local_attachments import (
    CLAUSES, FIXED, HISTORY, ROOT, UNITS, forced_sum_signs, grid_clauses, threshold,
)
from local_suppliers import check_inputs, constraints, rebuild_pool
from pysat.solvers import Solver

from topology_by_example import finite_sums as fs
from topology_by_example import sum_witnesses as sw
from topology_by_example.content import load_content
from topology_by_example.profile_dag import exact_model_count
from topology_by_example.scoring import SnapshotMeasurement, load_bounds_history

# Finitely many orbits is already false. The four remaining signs are conjunctions
# when all the summands have a certificate of finitely many clopens.
GROUP = (fs.GROUPS[1], *fs.GROUP_SIZES)
assert fs.GROUPS[0] == "finitely-many-orbits" and len(GROUP) == 4


def grid_generators(theory, neutral: dict[str, bool], units: list[str],
                    restrictions: tuple[str, ...]) -> set[str]:
    """For each possible change enumerate minimal profiles containing it.

    Block supersets of each one found. The union of the generators inside
    any compatible profile is that profile. Verify this cover separately
    with a second solver. Only this last property is needed for the bound.
    """
    clauses = [
        *theory.zfc_clauses,
        *theory.ambient_units(units),
        *grid_clauses(theory, restrictions),
    ]
    changes = [theory.lit(p, not b) for p, b in neutral.items()]
    masks: set[frozenset[int]] = set()
    for p in changes:
        with Solver(name="g4", bootstrap_with=clauses) as solver:
            solver.set_phases([-q for q in changes])
            solver.add_clause([p])
            for mask in masks:
                if p in mask:
                    solver.add_clause([-q for q in mask])
            while solver.solve():
                model = set(solver.get_model())
                for q in changes:
                    if q == p or q not in model:
                        continue
                    # Try deleting q without adding anything to the support.
                    zero = [-r for r in changes if r not in model]
                    if solver.solve(assumptions=[-q, *zero]):
                        model = set(solver.get_model())
                mask = frozenset(model.intersection(changes))
                assert p in mask
                masks.add(mask)
                solver.add_clause([-q for q in mask])

    for p in changes:
        with Solver(name="m22", bootstrap_with=clauses) as check:
            assert check.solve()
            for mask in masks:
                if p in mask:
                    check.add_clause([-q for q in mask])
            assert not check.solve(assumptions=[p])
    return {"".join("1" if q in m else "0" for q in changes) for m in masks | {frozenset()}}


def supplier_rows(code, coded, live: list[str]) -> tuple[set[str], set[str]]:
    """Two projections of the other permitted summands.

    Keep every unknown for Euler corrections. The separate group refinement
    requires both first-layer inputs to be known on every summand. If any
    size is unknown the whole size layer is unavailable on that summand.
    """
    put = itemgetter(*(code.index[p] for p in live))
    orbit = code.index[fs.GROUPS[0]]
    group = itemgetter(*(code.index[p] for p in GROUP))
    fg, empty = code.index[fs.FG], code.at[fs.EMPTY]
    homology, positive = set(), set()
    for s, _ in coded:
        if s[empty] != "0":
            continue
        if s[fg] == "0":
            homology.add("".join(put(s)) + "".join(group(s)))
        if s[orbit] != "?" and code.finite_clopens(s):
            signs = "".join(group(s))
            if signs[0] == "?":
                continue
            if "?" in signs:
                signs = signs[0] + "1" * len(fs.GROUP_SIZES)
            if "0" in signs:
                positive.add("".join(put(s)) + signs)
    return homology, positive


def euler_columns(m: SnapshotMeasurement, code, live: list[str]) -> list[int]:
    """Every Euler correction uses the figure-eight as negative unit.

    The change columns of this summand are common to all three corrections.
    Keep all other signs, including the ones distinguishing the corrections.
    """
    row = next(row for sid, zfc, row in m.rows if zfc and sid == "figure-eight")
    (signs, _), = code.encode(fs.forced_rows(m.engine.theory, [row]))
    assert signs[code.index[fs.FG]] == "0" and signs[code.at[fs.EMPTY]] == "0"
    columns = live + list(GROUP)
    assert all(signs[code.index[p]] != "?" for p in columns)
    changed = [p for p in columns if signs[code.index[p]] == "1"]
    print("Common changes for Euler", ", ".join(changed), flush=True)
    return [i for i, p in enumerate(columns) if p not in changed]


def count_formula(rows: set[str]) -> int:
    """Independently reduce and count fully certified outputs.

    Let X be the set of changes. A row is usable if its possible changes
    are contained in X. Every change must be supplied by some usable row.
    The auxiliary variables for usability are determined by X.
    """
    n = len(next(iter(rows)))
    assert "0" * n in rows  # The empty output is allowed in our overestimate.
    needed = constraints(rows)
    clauses = []
    covers = [[] for _ in range(n)]
    bits = [1 << i for i in reversed(range(n))]
    for j, (possible, required) in enumerate(needed.items(), n + 1):
        support = [i + 1 for i, bit in enumerate(bits) if possible & bit]
        clauses.append((j, *(-v for v in support)))
        clauses.extend((-j, v) for v in support)
        for i, bit in enumerate(bits):
            if required & bit:
                covers[i].append(j)
    clauses.extend((-(i + 1), *cover) for i, cover in enumerate(covers))
    return exact_model_count(n + len(needed), clauses)[0]


def refined_counts(live: list[str], grid: set[str], homology: set[str], positive: set[str],
                   keep: list[int], *, cross_check: bool = False) -> tuple[int, int]:
    """Count outputs fully certified on the ordinary sum coordinates.

    Add a generator setting just the four group changes. Every attainable
    ordinary projection now has exactly one output with all four signs
    negative. This makes the difference count positive signatures.
    """
    fg = live.index(fs.FG)
    width = len(GROUP)
    tagged = positive | grid | {"0" * len(live) + "1" * width}
    project = itemgetter(*keep)
    corrected = {"".join(project(s)) for s in homology | grid if s[fg] == "0"}
    rows = [tagged, {s[:-width] for s in tagged}, corrected]
    cases = [(fs._compact(r), 0) for r in rows]
    print("Reduced matrix sizes", [len(r) for r, _ in cases], flush=True)
    counts = fs.count_matrices(cases, native=True)
    if cross_check:
        for matrix, expected in zip(rows, counts, strict=True):
            actual = count_formula(matrix)
            print(f"Boolean count {actual:,}, native count {expected:,}", flush=True)
            assert actual == expected
    full, base, correction = counts
    print(f"Group layer {full:,} minus {base:,} = {full - base:,}")
    print(f"Euler layer {correction:,}")
    return full - base, correction


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check-suppliers", action="store_true")
    parser.add_argument("--cross-check", action="store_true")
    args = parser.parse_args()
    snap = load_bounds_history(HISTORY)[-1]
    bounds = snap.scoring_bounds
    print(f"{snap.id}   {bounds.n_props} properties", flush=True)
    with SnapshotMeasurement(load_content()) as m:
        assert len(m.all_ids) == bounds.n_props == 273 and not snap.pending
        theory = m.theory
        laws = fs.sum_laws(m.engine, m.all_ids)
        assert set(bounds.semilattice_keep) == set(laws)
        # There is only one context in either plain count. The extra
        # disjoint non-CH branch requires a property outside this alphabet.
        assert sw.SMALL not in m.all_ids
        assert laws[fs.FG] and not set((*GROUP, fs.GROUPS[0], fs.HFPP, fs.EULER)) & laws.keys()
        forced = forced_sum_signs(m)
        live = sorted(set(laws) - {p.removeprefix("~") for p in forced})
        assert len(laws) == 222 and len(live) == 75
        neutral = {p: laws[p] for p in live} | dict.fromkeys(GROUP, True)
        basic = theory.count_zfc(sorted(laws), ambient=[*forced, "~finitely-many-orbits"])[0]
        print(f"Ordinary laws alone {basic:,}", flush=True)

        generic = theory.count_zfc(m.all_ids, ambient=["t0", "has-generic-point"])[0]
        code, coded = rebuild_pool(m)
        if args.check_suppliers:
            check_inputs(code, coded, theory)
        homology, positive = supplier_rows(code, coded, live)
        del coded
        keep = euler_columns(m, code, live)
        print(f"Other summands, {len(homology):,} homology and {len(positive):,} group rows")
        z, c = bounds.l_zfc_eff, bounds.l_cons_eff
        local = "locally-contractible"
        weak = "weakly-locally-contractible"
        for family, guards, direct_guards, restrictions in (
            ("Original", [local], [local], ROOT + FIXED),
            ("Weakly locally contractible", [weak], [weak], CLAUSES),
            ("T0, weakly locally contractible for direct outputs", ["t0"], ["t0", weak], CLAUSES),
            ("All, locally contractible for direct outputs", [], [local], CLAUSES),
        ):
            grid = grid_generators(theory, neutral, [*UNITS, *guards], restrictions)
            direct = theory.count_zfc(
                m.all_ids, ambient=[*UNITS, *direct_guards],
                extra_clauses=grid_clauses(theory, restrictions),
            )[0]
            print(f"{family}, grid generators {len(grid):,}, direct outputs {direct:,}", flush=True)
            group, euler = refined_counts(
                live, grid, homology, positive, keep, cross_check=args.cross_check,
            )
            # Give both HFPP signs everywhere. Euler allows one further copy
            # of the fully signed sums in the finite homology layer.
            sums = 2 * (basic + group + euler)
            total = sums + direct + generic
            for name, n in (("Sums", sums), ("Including direct grids and T0 generic", total)):
                bits = log2((1 + n / z) * (1 + n / c)) / 2
                print(f"{name} {n:,}   {bits:.7f} bits")
            print(f"Short of the target by {threshold(z, c) - total:,} profiles", flush=True)
            assert total < threshold(z, c)


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
