"""Find a largest Boolean subcube of the full profile theory, or replay the experiment."""

import argparse
import hashlib
import json
from collections import Counter
from dataclasses import replace
from fractions import Fraction
from itertools import product
from pathlib import Path

from pysat.examples.rc2 import RC2
from pysat.formula import WCNF
from pysat.solvers import Solver

from topology_by_example.content import load_content
from topology_by_example.modelcount import count_models
from topology_by_example.profile_dag import exact_model_count, extract_theory_cnf, has_pyganak

RULES = {
    "k1-space-network-implies-countable-tightness",
    "weakly-locally-compact-network-meta-lindelof-implies-para-lindelof",
    "injectively-path-connected-isolated-implies-subsingleton",
    "connected-locally-injectively-path-connected-isolated-implies-subsingleton",
}
FIRST_NINE = {
    "hyperconnected-isolated-implies-countable-pi-weight",
    "hyperconnected-isolated-implies-homeomorphism-fixed-point",
    "locally-countable-locally-injectively-path-connected-implies-discrete",
    "locally-injectively-path-connected-isolated-implies-closed-point",
    "t0-focal-point-implies-homeomorphism-fixed-point",
    "t0-generic-point-implies-homeomorphism-fixed-point",
    "t0-torsion-finitely-many-orbits-implies-d-space",
    "td-generic-point-implies-isolated-point",
    "ultraconnected-closed-point-implies-homeomorphism-fixed-point",
}
ELEMENTARY_RULES = FIRST_NINE | {
    "core-compact-network-meta-lindelof-implies-para-lindelof",
    "core-compact-sigma-locally-finite-network-implies-countable-tightness",
    "locally-countable-baire-td-ccc-implies-countable-pi-weight",
    "locally-countable-baire-td-implies-countable-pi-character",
    "locally-countable-meta-lindelof-implies-para-lindelof",
    "locally-countable-second-category-td-implies-isolated-point",
    "nonempty-t0-torsion-finitely-many-orbits-implies-closed-point",
    "open-orbits-isolated-implies-closed-point",
    "weakly-lindelof-core-compact-network-implies-separable",
    "weakly-lindelof-locally-countable-implies-separable",
    "weakly-lindelof-weakly-locally-compact-network-implies-separable",
}
FOLLOW_UP = {
    "connected-core-compact-meta-lindelof-network-implies-countable-network",
    "connected-locally-countable-meta-lindelof-implies-countable",
    "core-compact-locally-pseudometrizable-meta-lindelof-implies-sigma-locally-finite-base",
    "core-compact-locally-pseudometrizable-weakly-lindelof-implies-countable-pi-weight",
    "finite-cantor-bendixson-rank-generic-point-implies-fixed-point-property",
    "generic-point-t0-torsion-finitely-many-orbits-implies-fixed-point-property",
    "locally-countable-baire-open-orbits-implies-partition-topology",
    "locally-countable-meta-lindelof-implies-sigma-locally-finite-network",
    "locally-countable-second-category-open-orbits-t0-implies-isolated-point",
    "locally-countable-van-douwen-large-implies-closed-discrete-continuum",
    "separable-scattered-countable-dense-homogeneous-implies-discrete",
}
SHATTER_44 = {
    "connected-core-compact-para-lindelof-implies-lindelof",
    "core-compact-pseudonormal-closed-point-implies-not-nowhere-locally-compact",
    "core-compact-pseudonormal-t0-meta-lindelof-countably-metacompact-implies-locally-relatively-compact",
    "core-compact-pseudonormal-t0-submetacompact-implies-locally-relatively-compact",
    "core-compact-pseudonormal-van-douwen-d-space-implies-locally-relatively-compact",
    "pseudonormal-t0-meta-lindelof-countably-metacompact-connected-locally-injectively-path-connected-implies-injectively-path-connected",
    "pseudonormal-t0-submetacompact-connected-locally-injectively-path-connected-implies-injectively-path-connected",
    "pseudonormal-van-douwen-d-space-connected-locally-injectively-path-connected-implies-injectively-path-connected",
    "semi-hausdorff-density-at-most-c-implies-below-measurable",
    "t0-semiregular-density-at-most-c-implies-below-measurable",
}
COMBINED = RULES | ELEMENTARY_RULES | FOLLOW_UP | SHATTER_44

# SHA-256 of sorted property names and sorted clauses before the relevant additions.
SAVED = {
    "a4d86878cc455541850ca567dbc30ab88637930e0521352e4190d8f5021c0897": "cube.json",
    "dac49160380e48c9c83ecd195662c0ae9e1f2d3a70029e95f717fbeca5e3158a": "cube-c10162590.json",
    "c5ba9569c35a4c805832d87acd302defafc664df8da66c686dc3ccd022d3bdb0": "cube-26f2d88f3.json",
    "b6b978742583a1cd140edfff62163ca19f73383632e848185fcec190aa24d0fa": "cube-b3c84db49.json",
}


def clauses(theory, all_contexts):
    result = set(theory.zfc_clauses)
    if all_contexts:
        for group in theory.conditional_clauses.values():
            result.update(group)
    return sorted(result)


def check(n, cnf, fixed):
    if not all(1 <= abs(x) <= n and -x not in fixed for x in fixed):
        raise ValueError("Invalid partial assignment")
    if any(fixed.isdisjoint(c) for c in cnf):
        raise ValueError("Some clause can be falsified by a completion")


def maxima(n, cnf, project=None):
    """All optima, optionally one per distinct restriction to project."""
    def selector(x):
        return x if x > 0 else n - x

    w = WCNF()
    for c in cnf:  # TheoryCNF already drops tautologies.
        w.append([selector(x) for x in c])
    for i in range(1, n + 1):
        w.append([-i, -(n + i)])
        w.append([-i], weight=1)
        w.append([-(n + i)], weight=1)

    optimum = None
    with RC2(w, solver="g4", adapt=True) as solver:
        while (model := solver.compute()) is not None:
            if optimum is None:
                optimum = solver.cost
            if solver.cost != optimum:
                break
            fixed = {x if x <= n else n - x for x in model if 1 <= x <= 2 * n}
            check(n, cnf, fixed)
            if len(fixed) != optimum:
                raise ValueError("Inconsistent solver cost")
            yield fixed
            if project is None:
                # No other optimum can strictly contain this set of fixed literals.
                solver.add_clause([-selector(x) for x in fixed])
            else:
                # Block the exact three-way state (+, -, free) on the selected properties.
                solver.add_clause([-selector(x) if x in fixed else selector(x)
                                   for i in project for x in (i, -i)])


def describe(names, fixed):
    return {"true": [p for i, p in enumerate(names, 1) if i in fixed],
            "free": [p for i, p in enumerate(names, 1) if i not in fixed and -i not in fixed]}


def survivors(n, fixed, extra):
    """Enumerate just the relevant free coordinates, then restore the other factors of two."""
    extra = [c for c in extra if fixed.isdisjoint(c)]
    relevant = {abs(x) for c in extra for x in c} - set(map(abs, fixed))
    count = 0
    for values in product(*[(i, -i) for i in sorted(relevant)]):
        row = fixed.union(values)
        if all(not row.isdisjoint(c) for c in extra):
            count += 1
    return count << (n - len(fixed) - len(relevant))


def surviving_dimension(n, fixed, extra):
    """Largest subcube left inside a fixed cube, or None if it was eliminated."""
    remaining = [tuple(x for x in c if -x not in fixed)
                 for c in extra if fixed.isdisjoint(c)]
    # Only formerly free literals remain, so each new selector costs one dimension.
    additional = next(maxima(n, remaining), None)
    return None if additional is None else n - len(fixed) - len(additional)


def union_count(n, cubes, extra):
    """Count the union under extra constraints by subtracting its complement."""
    if len(cubes) == 1:
        return survivors(n, cubes[0], extra)
    common = set.intersection(*cubes)
    base = [(x,) for x in common] + extra
    outside = [tuple(-x for x in sorted(cube - common, key=abs)) for cube in cubes]
    return count_models(base, n)[0] - count_models(base + outside, n)[0]


def replay(content, theory, after, args):
    # Recompute the characterisation clauses as well as the explicit implications.
    rules = args.rules or RULES
    old = replace(content, theorems={k: v for k, v in content.theorems.items() if k not in rules})
    before = clauses(extract_theory_cnf(old), args.all_contexts)
    digest = hashlib.sha256(json.dumps([theory.all_props, before]).encode()).hexdigest()
    print("Baseline SHA-256:", digest)
    extra = sorted(set(after) - set(before))
    if len(extra) != len(rules) or set(before) - set(after):
        raise ValueError(f"Expected exactly {len(rules)} additional clauses")
    with Solver(name="g4", bootstrap_with=before) as solver:
        gaps = sum(solver.solve(assumptions=[-x for x in c]) for c in extra)
    essential = 0
    for c in extra:
        with Solver(name="g4", bootstrap_with=[d for d in after if d != c]) as solver:
            essential += solver.solve(assumptions=[-x for x in c])
    print("Not implied before:", gaps, "Still needed alongside the other additions:", essential)

    n = theory.nvars
    support = sorted({abs(x) for c in extra for x in c})
    print("Properties in pattern order:", *(theory.all_props[i - 1] for i in support))
    cubes = list(maxima(n, before, None if args.census else support))
    if not cubes:
        raise ValueError("The baseline theory is inconsistent")
    dim = n - len(cubes[0])
    results, counts, dimensions = {}, Counter(), {}
    for fixed in cubes:
        pattern = "".join("+" if i in fixed else "-" if -i in fixed else "?" for i in support)
        counts[pattern] += 1
        if pattern not in results:
            results[pattern] = Fraction(survivors(n, fixed, extra), 2**dim)
            if args.census and results[pattern]:
                dimensions[pattern] = surviving_dimension(n, fixed, extra)
    print("Before:", len(before), "clauses, maximum dimension", dim)
    if not args.census or args.patterns:
        for pattern, fraction in sorted(results.items()):
            print(pattern, fraction, f"({counts[pattern]} cubes)" if args.census else "",
                  f"largest subcube dimension {dimensions[pattern]}" if pattern in dimensions else "")
    print("Largest fraction left:", max(results.values()))
    if args.census:
        histogram = Counter()
        for pattern, count in counts.items():
            histogram[results[pattern]] += count
        for fraction, count in sorted(histogram.items()):
            print(f"{count} cubes retain {fraction} of their assignments")
        print("At least half excluded:", sum(c for f, c in histogram.items() if 2 * f <= 1))
        by_dimension = Counter()
        for pattern, dim_left in dimensions.items():
            by_dimension[dim_left] += counts[pattern]
        for dim_left, count in sorted(by_dimension.items()):
            print(f"{count} cubes have largest surviving subcube dimension {dim_left}")
        fixed_sets = {frozenset(map(abs, cube)) for cube in cubes}
        print(len(cubes), "cubes with", len(fixed_sets), "distinct sets of free properties")
        print("Always free:", n - len(set().union(*fixed_sets)))
        print("Union before and after:", union_count(n, cubes, []), union_count(n, cubes, extra))
    if args.global_count:
        if rules == ELEMENTARY_RULES:
            omit = ELEMENTARY_RULES - FIRST_NINE
            first = replace(content, theorems={k: v for k, v in content.theorems.items() if k not in omit})
            middle = clauses(extract_theory_cnf(first), args.all_contexts)
            print("All rows after the first nine:", exact_model_count(n, middle)[0])
        print("All rows before and after:", exact_model_count(n, before)[0],
              exact_model_count(n, after)[0])
    if digest in SAVED:
        cube = json.loads(Path(__file__).with_name(SAVED[digest]).read_text())
        fixed = {i if p in cube["true"] else -i for i, p in enumerate(theory.all_props, 1)
                 if p not in cube["free"]}
        check(n, before, fixed)
        if describe(theory.all_props, fixed) != cube or n - len(fixed) != dim:
            raise ValueError("Invalid saved optimum")
        print("Saved cube:", survivors(n, fixed, extra), "of", 2**dim, "left")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--replay", dest="rules", action="store_const", const=RULES,
                      help="measure the four rules on this checkout")
    mode.add_argument("--elementary", dest="rules", action="store_const", const=ELEMENTARY_RULES,
                      help="replay the twenty elementary exclusions instead of the original four")
    mode.add_argument("--shatter-44", dest="rules", action="store_const", const=SHATTER_44,
                      help="replay the ten implications targeting the remaining 44-dimensional cubes")
    mode.add_argument("--combined", dest="rules", action="store_const", const=COMBINED,
                      help="replay all 45 implications together against the same baseline")
    mode.add_argument("--batch", type=Path, help="replay a file of theorem IDs, one per line")
    parser.add_argument("--save-maxima", type=Path, metavar="FILE",
                        help="save all current maxima as JSON lines for the next search")
    parser.add_argument("--census", action="store_true", help="replay and count all maxima before and after")
    parser.add_argument("--patterns", action="store_true", help="show individual patterns during a census")
    parser.add_argument("--global-count", action="store_true",
                        help="replay and count the entire theory before and after (needs pyganak)")
    parser.add_argument("--all-contexts", action="store_true",
                        help="also require the full row to survive each conditional theory")
    args = parser.parse_args()
    if args.global_count and not has_pyganak():
        parser.error("--global-count requires pyganak")
    content = load_content(study_manifests=False)
    if content.problems:
        parser.error("\n".join(content.problems))
    if args.batch:
        args.rules = set(args.batch.read_text(encoding="utf-8").split())
        if not args.rules:
            parser.error("The batch is empty")
        missing = args.rules - content.theorems.keys()
        if missing:
            parser.error("Unknown theorem IDs: " + ", ".join(sorted(missing)))
    theory = extract_theory_cnf(content)
    after = clauses(theory, args.all_contexts)
    if args.rules or args.census or args.global_count:
        replay(content, theory, after, args)
    current = maxima(theory.nvars, after)
    fixed = next(current, None)
    if fixed is None:
        parser.error("The theory is inconsistent")
    print("Current:", len(after), "clauses, maximum dimension", theory.nvars - len(fixed))
    if args.save_maxima:
        with args.save_maxima.open("x", encoding="utf-8") as out:
            print(json.dumps(describe(theory.all_props, fixed)), file=out)
            total = 1
            for total, cube in enumerate(current, 2):
                print(json.dumps(describe(theory.all_props, cube)), file=out)
        print("Current maximum cubes:", total)
    elif args.census:
        print("Current maximum cubes:", 1 + sum(1 for _ in current))
    print(json.dumps(describe(theory.all_props, fixed), indent=2))


if __name__ == "__main__":
    main()
