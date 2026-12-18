"""Optional analysis of clause widths in the 32-property projection. Run from the repo root."""

from collections import Counter
from itertools import combinations

from pysat.solvers import Solver

from topology_by_example.content import axiom_closure, induced_implications, load_content
from topology_by_example.frontier import Theory
from topology_by_example.modelcount import count_models
from topology_by_example.profile_dag import family_witness


def project(content, properties, assume):
    """Count precisely by covering the cube with disjoint satisfiable/unsatisfiable boxes."""
    theory = Theory(content, assume=assume)
    axioms = axiom_closure(content, assume)
    indices = {theory.var[name]: i for i, name in enumerate(properties, 1)}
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


if __name__ == "__main__":
    data = load_content(study_manifests=False)
    assert not data.problems, data.problems
    family = data.profile_families["independent-projection"]
    properties = tuple(dict(family.initial))
    assert len(properties) == 32
    for assume, guard in [((), "~ch"), (("ch",), None)]:
        clauses = widths(*project(data, properties, assume))
        # A forbidden partial assignment must have no witness in the applicable family.
        for clause in clauses:
            request = {properties[abs(i) - 1]: i < 0 for i in clause}
            assert family_witness(family, request, guard) is None
