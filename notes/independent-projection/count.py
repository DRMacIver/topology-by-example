"""Reproduce the bounds in README.md from the checked catalogue. Run from the repo root."""

from collections import Counter
from itertools import combinations

from pysat.solvers import Solver

from topology_by_example.content import (
    axiom_closure, induced_implications, evaluate, expr_str, load_content, space_requirements,
)
from topology_by_example.frontier import Theory
from topology_by_example.modelcount import count_models

PROPERTIES = """
collectionwise-normal
finite-dimensional
weakly-locally-simply-connected
locally-injectively-path-connected
closed-retracts
meta-lindelof
van-douwen-d-space
radial
abelian-fundamental-group
shrinking
nowhere-locally-compact
alpha-3
euler-characteristic-zero
h-space
cardinality-less-than-2-to-c
closed-discrete-continuum
weight-at-most-c
strongly-locally-homogeneous
baire
semilocally-contractible
countable-pi-character
trivial-first-homology
cozero-complemented
finitely-many-orbits
torsion-free-homology
weakly-lindelof
completely-normal
homeomorphism-fixed-point-property
k1-space
finitely-generated-homology
countable-dimensional
compact-open-homeo-group
""".split()
# Coordinate numbers here and in the output are one-based.
CORE = [i for i in range(1, 33) if i not in (13, 24, 28, 32)]
FREE = [2, 6, 8, 9, 10, 12, 15, 16, 19, 21, 22, 23, 25, 27, 29, 31]
OR = {14, 16}


def project(content, assume):
    """Count precisely by covering the cube with disjoint satisfiable/unsatisfiable boxes."""
    theory = Theory(content, assume=assume)
    axioms = axiom_closure(content, assume)
    indices = {theory.var[name]: i for i, name in enumerate(PROPERTIES, 1)}
    offset = max(theory.var.values())

    def split(lit):
        # Replace each projected literal by a positive, independent switch.
        # Both switches off forbids using either sign to satisfy a clause.
        if abs(lit) not in indices:
            return lit
        return lit + offset if lit > 0 else -lit

    def coord(lit):
        return indices[abs(lit)] * (1 if lit > 0 else -1)

    def clauses():
        for t in content.implications(axioms) + induced_implications(content, axioms):
            if t.status == "lean":
                yield [theory.var[p] * (1 if v else -1) for p, v in t.implication_clause()] + [
                    -theory.var["?" + cid] for _, cid in t.conditions
                ]
        for cond in content.conditions.values():
            for p, v in cond.implied_by:
                if p in content.properties:
                    yield [theory.var[p] * (-1 if v else 1), theory.var["?" + cond.id]]

    blockers = set()
    boxes = Counter()
    strong = Solver(name="g4")
    for clause in clauses():
        if not any(-x in clause for x in clause):
            strong.add_clause([split(x) for x in clause])

    def visit(free, fixed):
        if not theory.solver.solve(assumptions=fixed):
            boxes["rejected"] += 1
            core = theory.solver.get_core()
            for lit in core.copy():
                if not theory.solver.solve(assumptions=[x for x in core if x != lit]):
                    core = theory.solver.get_core()
            blockers.add(frozenset(-coord(x) for x in core))
            return 0
        off = [-split(-x) for x in fixed] + [-split(y) for x in free for y in (x, -x)]
        if strong.solve(assumptions=off):
            boxes["accepted"] += 1
            return 1 << len(free)
        # A clause needs a projected literal. Branch on one from the conflict.
        core = {-lit for lit in strong.get_core()}
        x = max(free, key=lambda v: (int(split(v) in core) + int(split(-v) in core), -v))
        assert split(x) in core or split(-x) in core
        return visit(free - {x}, fixed + [x]) + visit(free - {x}, fixed + [-x])

    try:
        total = visit(set(indices), [])
        print(assume or "ZFC", total, total / 2**32, dict(boxes))
        return total, blockers
    finally:
        strong.delete()
        theory.close()


def primes(clauses):
    """Resolution closure with subsumption, giving all prime implicates of this small CNF."""
    while True:
        new = set()
        for a, b in combinations(clauses, 2):
            conflict = [x for x in a if -x in b]
            if len(conflict) == 1:
                x, = conflict
                r = (a | b) - {x, -x}
                if not any(c <= r for c in clauses):
                    new.add(r)
        if not new:
            return clauses
        clauses |= new
        clauses = {a for a in clauses if not any(b < a for b in clauses)}


def widths(total, blockers):
    clauses = primes(blockers)
    for k in sorted(set(map(len, clauses))):
        cnf = [tuple(c) for c in clauses if len(c) <= k]
        n, _ = count_models(cnf, 32)
        print("width", k, "cumulative clauses", len(cnf), "survivors", n, n / 2**32)
        for c in sorted(tuple(sorted((-i for i in c), key=abs)) for c in clauses if len(c) == k):
            print("  forbidden", *c)
    assert count_models([tuple(c) for c in clauses], 32)[0] == total
    return clauses


def summands(content):
    """ZFC examples, extended by a small grid of products."""
    leaves = [s for s in sorted(content.spaces) if not space_requirements(content, s)]
    first = """
        alexandroff-duplicate-cantor arens-space long-line baire-metric-c
        countable-dimensional-erdos-star descending-comb countable-star
        indiscrete-power-set-reals arcless-dense-comb closed-long-ray
        double-arrow-square fortissimo-sierpinski closed-ray-omega-one
        rationals cantor-cube-two-to-c baire-space cofinite-power-set-reals
    """.split()
    second = """
        rationals circle figure-eight real-projective-plane sphere
        suspended-projective-plane five-sheet-presentation
    """.split()
    assert set(first + second) <= set(leaves)
    products = [("product", (a, b)) for a in first for b in second]
    rows = {}
    for expr in leaves + products:
        row = evaluate(content, expr)
        assert not row.contradictions, row.contradictions
        rows[expr_str(expr)] = {p: d.value for p, d in row.derivations.items() if d.status == "lean"}
    print("leaves", len(leaves), "products", len(products))
    return rows


def profiles(masks, pool, marker=0):
    """Yield the bit sets of normalised negatives in certifiable sum profiles.

    A required marker is included once. All other summands must be in the pool.
    Keep only summands that meet every positive demand. Each negative that the
    marker does not supply must have at least one remaining witness.
    """
    def visit(j, eligible, needs, bits):
        if j == len(CORE):
            yield bits
            return
        i = CORE[j]
        if marker & masks[-i]:
            yield from visit(j + 1, eligible, needs, bits | (1 << i))
        elif eligible & masks[-i]:
            yield from visit(j + 1, eligible, needs + [masks[-i]], bits | (1 << i))
        if not marker or marker & masks[i]:
            smaller = eligible & masks[i]
            if (marker or smaller) and all(smaller & m for m in needs):
                yield from visit(j + 1, smaller, needs, bits)

    yield from visit(0, pool, [], 0)


def markers(rows, masks, pool):
    """An isolated point, or a unique connected component of its homeomorphism type."""
    names = list(rows)
    fixed = set()
    for name in ("one-point-space", "unit-interval", "sphere-cross-three-sphere-stick",
                 "real-projective-plane", "long-line", "free-ultrafilter-topology"):
        marker = 1 << names.index(name)
        m = rows[name]
        assert m["connected"] and m["homeomorphism-fixed-point-property"]

        def distinct(row):
            if name == "one-point-space":
                return row.get("has-isolated-point") is False
            # The marker is nontrivial. An infinite compact marker cannot
            # occur even as a subspace of an anticompact summand.
            assert m.get("countable") is False or m.get("compact") is False
            if row.get("totally-disconnected"):
                return True
            if m.get("countable") is False and m.get("compact") and row.get("anticompact"):
                return True
            return row.get("connected") and any(row.get(p) == (not v) for p, v in m.items())

        eligible = sum(1 << j for j, x in enumerate(rows.values()) if distinct(x))
        assert not marker & eligible
        if name == "unit-interval":
            # Every switch witness differs on one of FREE, or cannot contain this component.
            assert all(marker & masks[i] for i in FREE)
            for k in FREE:
                assert witness(masks, eligible, [i if i != k else -i for i in FREE])
        fixed.update(profiles(masks, eligible, marker))
        print("with fixed points, cumulative", name, len(fixed))
    return len(fixed)


def witness(masks, pool, literals):
    for i in literals:
        pool &= masks[i]
    return pool


def examples(content, rows, clauses):
    for i in CORE:
        prop = PROPERTIES[i - 1]
        t = content.theorems["sum-" + prop]
        assert t.status == "lean" and t.operator == "sum" and not t.axioms and not t.conditions
        if i not in OR:
            assert t.rule == "iff-all" and t.rule_property == prop
        else:
            assert {frozenset(c) for c in t.clauses} == {
                frozenset([("result", prop, False), ("arg1", prop, True), ("arg2", prop, True)]),
                *(frozenset([(role, prop, False), ("result", prop, True)])
                  for role in ("arg1", "arg2")),
            }
    masks = Counter()
    for j, row in enumerate(rows.values()):
        for i, p in enumerate(PROPERTIES, 1):
            if p in row:
                masks[i if row[p] != (i in OR) else -i] |= 1 << j
    pool = (1 << len(rows)) - 1
    names = list(rows)
    for k in [0, *FREE]:
        eligible = witness(masks, pool, [i if i != k else -i for i in FREE])
        assert eligible
        print("switch", k, names[(eligible & -eligible).bit_length() - 1])

    def possible(lits):
        norm = [x if abs(x) not in OR else -x for x in lits]
        if any(abs(x) not in CORE for x in norm):
            return bool(witness(masks, pool, norm))
        m = witness(masks, pool, [x for x in norm if x > 0])
        return m and all(masks[x] & m for x in norm if x < 0)

    for c in clauses:
        assert not possible([-i for i in c])
        if all(possible([-i for i in c if i != j]) for j in c):
            print("sharp", *sorted((-i for i in c), key=abs))
    doubled = sum(1 for _ in profiles(masks, pool))
    fixed = markers(rows, masks, pool)
    print("double", doubled, "fixed", fixed, "lower", doubled + fixed)
    return masks, pool


def small_patterns(masks, pool, clauses):
    """Coverage of signed subassignments of the 28 coordinates with exact sum rules."""
    for k in range(2, 6):
        counts = Counter()
        for axes in combinations(CORE, k):
            def visit(j, eligible, needs, partial):
                if j == k:
                    if eligible and all(m & eligible for m in needs):
                        counts["constructed"] += 1
                    elif any(c <= partial for c in clauses):
                        counts["excluded"] += 1
                    else:
                        counts["unknown"] += 1
                    return
                i = axes[j]
                opposite = i if i in OR else -i
                visit(j + 1, eligible & masks[i], needs, partial | {opposite})
                visit(j + 1, eligible, needs + [masks[-i]], partial | {-opposite})
            visit(0, pool, [], set())
        print("signed patterns", k, dict(counts), counts["constructed"] / counts.total())


if __name__ == "__main__":
    data = load_content(study_manifests=False)
    assert not data.problems, data.problems
    zfc = widths(*project(data, ()))
    widths(*project(data, ("ch",)))
    small_patterns(*examples(data, summands(data), zfc), zfc)
