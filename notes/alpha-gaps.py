"""Reproduce the α-gap audit in alpha-gaps.md. Run from the repository root.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
"""

import argparse
from collections import Counter

from pysat.solvers import Solver

from topology_by_example.content import load_content
from topology_by_example.profile_dag import (
    extract_theory_cnf, precompute_space_rows, split_model_count,
)


ALPHA = ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")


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


def count_bands(cnf, props, theory, inclusions):
    """Count projected assignments after fixing each possible position in the chain."""
    index = {sign * theory.var[p]: sign * i
             for i, p in enumerate(props, 1) for sign in (1, -1)}
    clauses = [[index[x] for x in c] for c in cnf]
    counts = []
    for i in range(6):
        # Two bands with the same residual formula differ only on the
        # five fixed coordinates. Their sets of models are in bijection.
        j = next((k for k in range(i) if k in inclusions[i] and i in inclusions[k]), None)
        if j is None:
            units = [[index[x]] for (x,) in theory.ambient_units(band(i))]
            n = split_model_count(len(props), clauses + units, max_open=145, jobs=1)
        else:
            n = counts[j]
        counts.append(n)
        print(i, band(i), n, flush=True)
    print("Total", sum(counts))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--witnesses", action="store_true", help="list named examples by gap")
    parser.add_argument("--main", action="store_true", help="count the main-property bands")
    parser.add_argument("--study", action="store_true", help="project onto the 20-property study")
    parser.add_argument("--conditional", action="store_true", help="count the last two gaps across contexts")
    parser.add_argument("--count", action="store_true", help="count all six bands on the full projection")
    args = parser.parse_args()
    c = load_content()
    assert not c.problems, c.problems
    props = sorted(c.counted_properties)
    assert set(ALPHA) <= set(props)
    theory = extract_theory_cnf(c)
    print(len(props), "counted properties and", len(theory.zfc_clauses), "ZFC clauses.")
    projected = project(theory, props)
    fixed = [residual(projected, theory.var, i) for i in range(6)]
    inclusions = []
    for i, a in enumerate(fixed):
        with Solver(name="g4", bootstrap_with=list(a)) as solver:
            assert solver.solve(), band(i)
        row = [j for j, b in enumerate(fixed) if implies(a, b)]
        print(i, band(i), "is contained in", row, flush=True)
        inclusions.append(row)
    if args.witnesses:
        rows = precompute_space_rows(c)
        for i in range(1, 5):
            print(i, [(sid, "ZFC" if zfc else "conditional") for sid, zfc, r in rows
                      if r.get(ALPHA[i]) is True and r.get(ALPHA[i - 1]) is False])
    # After projection to the main properties only the last three
    # alpha coordinates remain. Count their four disjoint cases.
    cases = [["alpha-2"], band(3), band(4), ["~alpha-4"]]
    if args.main:
        main_props = sorted(c.main_properties.keys() & set(props))
        assert set(ALPHA) & set(main_props) == set(ALPHA[2:])
        counts = [theory.count_zfc(main_props, ambient=a)[0] for a in cases]
        print(len(main_props), "main properties", counts, sum(counts), flush=True)
    if args.study:
        study = c.slices["sequences-and-k-covers"]
        others = [p for p in study.properties if p not in ALPHA]
        for a in cases:
            print("Study projection", a, theory.count_zfc(others, ambient=a), flush=True)
    if args.conditional:
        for i in (3, 4):
            n, backend = theory.count_all_conditional_union(props, ambient=band(i))
            print("Across contexts", band(i), n, backend, flush=True)
    if args.count:
        count_bands(projected, props, theory, inclusions)


if __name__ == "__main__":
    main()
