"""Reproduce the α-gap audit in alpha-gaps.md. Run from the repository root.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
"""

import argparse
from collections import Counter

from pysat.solvers import Solver

from topology_by_example.content import load_content
from topology_by_example.profile_dag import extract_theory_cnf, precompute_space_rows


ALPHA = ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
GAME = ("strategically-k-menger", "t2", "gdelta-points")
GROUP = "admits-topological-group-structure"
WEAK = "weakly-first-countable"
# Leave general statements in place. They supply no clauses.
RULES = (
    "alpha-1-5-group-implies-alpha-1",
    "alpha-4-strategic-k-menger-implies-alpha-1",
    "alpha-4-strategic-k-menger-sequential-weak-base",
    "bounding-aleph-one-dyadic-alpha-4",
    "one-point-submetrizable-alpha-3",
    "product-alpha-1-5-convergent-sequence",
    "product-alpha-2",
    "product-alpha-3",
    "product-alpha-3-alpha-4",
)


def band(i):
    return (["~" + ALPHA[i - 1]] if i else []) + list(ALPHA[i:i + 1])


def insert_if_needed(solver, cnf, clause):
    # A tautology, or any other consequence of current clauses, adds nothing.
    if solver.solve(assumptions=[-x for x in clause]):
        solver.add_clause(list(clause))
        cnf.add(frozenset(clause))


def project(theory, props):
    """Eliminate uncounted properties by resolution, keeping original variable IDs."""
    cnf = set()
    with Solver(name="g4") as solver:
        for c in sorted(theory.zfc_clauses, key=lambda c: (len(c), c)):
            insert_if_needed(solver, cnf, c)
    extra = {theory.var[p] for p in theory.all_props if p not in props}
    while extra:
        freq = Counter(l for c in cnf for l in c)
        v = min(extra, key=lambda j: (freq[j] * freq[-j], j))
        pos = [c - {v} for c in cnf if v in c]
        neg = [c - {-v} for c in cnf if -v in c]
        cnf = {c for c in cnf if v not in c and -v not in c}
        # Existentially quantifying v means that no positive and negative
        # parent can simultaneously require opposite truth values for v.
        with Solver(name="g4", bootstrap_with=list(cnf)) as solver:
            for p in pos:
                for n in neg:
                    insert_if_needed(solver, cnf, p | n)
        extra.remove(v)
    return cnf


def residual(cnf, var, i):
    fixed = {var[p] if j >= i else -var[p] for j, p in enumerate(ALPHA)}
    return {c - {-v for v in fixed} for c in cnf if not c & fixed}


def implies(a, b):
    with Solver(name="g4", bootstrap_with=list(a)) as solver:
        return all(not solver.solve(assumptions=[-x for x in c]) for c in b - a)


def equivalent(a, b):
    return implies(a, b) and implies(b, a)


def check_alpha_three(theory):
    """Can we flip α₃ alone whenever α₄ holds and α₂ fails?"""
    clauses = set(map(frozenset, theory.zfc_clauses))
    left, right = (residual(clauses, theory.var, i) for i in (3, 4))
    assert equivalent(left, right)
    for ctx, extra in theory.conditional_clauses.items():
        conditions = set(map(frozenset, extra))
        a, b = (residual(conditions, theory.var, i) for i in (3, 4))
        if a != b:
            assert equivalent(left | a, right | b), ctx
    print("Flipping α₃ preserves all other", len(theory.all_props) - 1,
          "coordinates in ZFC and in each of", len(theory.conditional_clauses), "contexts.")


def check(before, after, props):
    assert before.var == after.var
    assert ("bounding-number-aleph-one",) in after.conditional_clauses
    v = before.var
    assert set(ALPHA + GAME + (WEAK, GROUP, "sequential")) <= set(props)
    # Under the game hypothesis the uncounted closed-pseudocharacter
    # coordinate can be replaced exactly by the two counted coordinates.
    with Solver(name="g4", bootstrap_with=before.zfc_clauses) as s:
        cp = v["countable-closed-pseudocharacter"]
        assert not s.solve(assumptions=[*map(v.get, GAME), -cp])
        for p in GAME[1:]:
            assert not s.solve(assumptions=[cp, -v[p]])
    old = project(before, props)
    ref = residual(old, v, 4)
    for i in range(1, 4):
        assert equivalent(ref, residual(old, v, i))
    print("All four baseline gaps have identical projected residual theories.")
    game = {-v[p] for p in GAME}
    added = {
        frozenset(game | {-v["alpha-4"], v["alpha-1"]}),
        frozenset(game | {-v["alpha-4"], -v["sequential"], v[WEAK]}),
        frozenset({-v[GROUP], -v["alpha-1-5"], v["alpha-1"]}),
    }
    # Includes induced and reuse clauses. Detect any additional effect of
    # product or compactification transfers before using inclusion-exclusion.
    # Compare even before projection so this remains valid when intersecting
    # conditional contexts, each of which quantifies its own auxiliary bits.
    expected = set(map(frozenset, before.zfc_clauses)) | added
    assert equivalent(set(map(frozenset, after.zfc_clauses)), expected)
    # All new clauses use counted properties only, so projection commutes.
    new = old | added
    print("The three counted clauses describe the entire ZFC change.")
    for i in (2, 3):
        assert equivalent(residual(new, v, i), residual(new, v, 4))
    check_alpha_three(before)
    check_alpha_three(after)
    for i in range(6):
        with Solver(name="g4", bootstrap_with=list(new)) as s:
            units = [u for (u,) in after.ambient_units(band(i))]
            assert s.solve(assumptions=units)
            fixed = [p if sign > 0 else "~" + p for p in props for sign in (1, -1)
                     if not s.solve(assumptions=units + [-sign * v[p]])]
            print(i, band(i), len(fixed), "fixed counted literals")
            if i == 4:
                print(" ".join(fixed))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--witnesses", action="store_true")
    parser.add_argument("--main", action="store_true", help="count the main-property bands")
    parser.add_argument("--study", action="store_true", help="project onto the 20-property study")
    parser.add_argument("--conditional", action="store_true", help="count the last two gaps across contexts")
    parser.add_argument("--gains", action="store_true", help="count deleted assignments")
    parser.add_argument("--count", action="store_true", help="also count the full baseline")
    args = parser.parse_args()
    c = load_content()
    assert not c.problems, c.problems
    props = sorted(c.counted_properties)
    for name in RULES:
        del c.theorems[name]
    before = extract_theory_cnf(c)
    current = load_content()
    after = extract_theory_cnf(current)
    print(len(props), "counted properties. ZFC clauses before and after",
          len(before.zfc_clauses), len(after.zfc_clauses))
    check(before, after, props)
    if args.witnesses:
        rows = precompute_space_rows(current)
        for i in range(1, 5):
            print(i, [(sid, "ZFC" if zfc else "conditional") for sid, zfc, r in rows
                      if r.get(ALPHA[i]) is True and r.get(ALPHA[i - 1]) is False])
    # On the main projection α₁ and α₁.₅ disappear. The last two gaps
    # are still equinumerous by the verified residual equivalences.
    if args.main:
        main_props = sorted(current.main_properties.keys() & set(props))
        assert set(ALPHA) & set(main_props) == set(ALPHA[2:])
        for label, theory in [("before", before), ("after", after)]:
            counts = [theory.count_zfc(main_props, ambient=a)[0]
                      for a in [["alpha-2"], band(4), ["~alpha-4"]]]
            counts.insert(1, counts[1])
            print(len(main_props), label, counts, sum(counts), flush=True)
    if args.study:
        study = current.slices["sequences-and-k-covers"]
        others = [p for p in study.properties if p not in ALPHA]
        for a in [["alpha-2"], band(3), band(4), ["~alpha-4"]]:
            print("Study", a, after.count_zfc(others, ambient=a), flush=True)
    if args.conditional:
        v = before.var
        assert {"dyadic", "metrizable"} <= set(props)
        assert set(before.conditional_clauses) == set(after.conditional_clauses)
        for ctx, clauses in before.conditional_clauses.items():
            expected = set(map(frozenset, clauses))
            if ctx == ("bounding-number-aleph-one",):
                expected.add(frozenset({-v["alpha-4"], -v["dyadic"], v["metrizable"]}))
            assert expected == set(map(frozenset, after.conditional_clauses[ctx]))
        with Solver(name="g4", bootstrap_with=before.zfc_clauses) as solver:
            assert not solver.solve(assumptions=[v["metrizable"], -v["alpha-3"]])

        def surviving(*extra):
            n, _ = before.count_all_conditional_union(props, ambient=[*band(4), *extra])
            print("Each of the last two gaps across contexts", extra, n, flush=True)
            return n

        lost = surviving(*GAME) + surviving("dyadic") - surviving(*GAME, "dyadic")
        print("Each of the last two gaps after, across contexts", surviving() - lost)
    if args.gains or args.count:
        def count(*ambient):
            n, backend = before.count_zfc(props, ambient=ambient)
            print(ambient, n, backend, flush=True)
            return n

        game = count(*band(4), *GAME)
        group = count(*band(1), GROUP)
        overlap = count(*band(1), GROUP, *GAME)
        weak = count("alpha-1", *GAME, "sequential", "~" + WEAK)
        delta = [weak, game + group - overlap, game, game, game, 0]
        print("Removed by band", delta, "total", sum(delta), flush=True)
        if args.count:
            middle = count(*band(4))
            baseline = [count(*band(0)), *([middle] * 4), count(*band(5))]
            updated = [n - d for n, d in zip(baseline, delta, strict=True)]
            print("Before", baseline, sum(baseline))
            print("After", updated, sum(updated))


if __name__ == "__main__":
    main()
