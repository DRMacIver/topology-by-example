"""Exact conditional profile count for the ambient region. Run from the project root."""

import argparse
import time
from collections import Counter
from pathlib import Path

from pysat.solvers import Solver

from topology_by_example.content import load_content
from topology_by_example.modelcount import count_models
from topology_by_example.profile_clauses import irredundant_prefix
from topology_by_example.profile_dag import extract_theory_cnf, split_cubes


def restrict(clauses, assignment):
    """Substitute a set of literals whose truth has already been established."""
    return {frozenset(v for v in c if -v not in assignment)
            for c in clauses if assignment.isdisjoint(c)}


def simplify(clauses):
    return set(map(frozenset, irredundant_prefix(tuple(tuple(sorted(c)) for c in clauses))))


def project(clauses, keep):
    """Existentially eliminate by resolution, skipping only entailed resolvents."""
    hidden = {abs(x) for c in clauses for x in c} - keep
    while hidden:
        counts = Counter(v for c in clauses for v in c)
        x = min(hidden, key=lambda i: (counts[i] * counts[-i], i))
        hidden.remove(x)
        pos = sorted((c - {x} for c in clauses if x in c), key=len)
        neg = sorted((c - {-x} for c in clauses if -x in c), key=len)
        clauses = {c for c in clauses if x not in c and -x not in c}
        if not pos or not neg:
            continue
        with Solver(name="g4", bootstrap_with=clauses) as solver:
            for c in pos:
                if not solver.solve(assumptions=[-v for v in c]):
                    continue
                for d in neg:
                    if any(-v in c for v in d):
                        continue
                    resolvent = c | d
                    if resolvent not in clauses and solver.solve(assumptions=[-v for v in resolvent]):
                        solver.add_clause(list(resolvent))
                        clauses.add(resolvent)
    return clauses


def prepare(theory, props, signs, unconditional=False, omit=()):
    """Counted variables agree across contexts. Auxiliary variables need not."""
    ambient = {theory.lit(p.lstrip("~"), not p.startswith("~")) for p in signs}
    with Solver(name="g4", bootstrap_with=theory.zfc_clauses) as solver:
        assert solver.solve(assumptions=list(ambient))
        fixed = {v for v in solver.get_model()
                 if not solver.solve(assumptions=[*ambient, -v])}
    assert ambient <= fixed
    keep = {theory.var[p] for p in props} - {abs(v) for v in fixed}
    base = simplify(restrict(theory.zfc_clauses, fixed))
    shared = simplify(project(base, keep))
    if not unconditional:
        contexts = [v for k, v in theory.conditional_clauses.items() if set(omit).isdisjoint(k)]
        extra = set()
        for clauses in contexts:
            extra |= {c for c in restrict(clauses, fixed) if all(abs(v) in keep for v in c)}
        shared = simplify(shared | extra)
        # Conjoining any constraint on the visible variables commutes with
        # projection. Use the common constraints to prune resolvents.
        for clauses in contexts:
            local = {c for c in restrict(clauses, fixed) if any(abs(v) not in keep for v in c)}
            if local:
                shared = simplify(project(base | shared | local, keep))
    return sorted(keep), sorted(tuple(sorted(c)) for c in shared)


def count(nvars, keep, clauses, limit=122):
    cubes = split_cubes(nvars, clauses, keep, max_open=limit)
    total = 0
    print(len(keep), "variables,", len(clauses), "clauses,", len(cubes), "cubes", flush=True)
    with Solver(name="g4", bootstrap_with=clauses) as solver:
        for index, cube in enumerate(cubes, 1):
            valid, literals = solver.propagate(assumptions=cube)
            if not valid:
                continue
            fixed = set(cube) | set(literals)
            rest = set(keep) - {abs(x) for x in fixed}
            simplified = simplify(restrict(clauses, fixed))
            n, _ = count_models([list(c) for c in simplified], nvars, sorted(rest))
            total += n
            if index == 1 or index % 50 == 0:
                print(index, total, time.strftime("%H:%M:%S"), flush=True)
    return total


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--unconditional", action="store_true")
    parser.add_argument("--omit", metavar="AXIOM", action="append", default=[],
                        help="exclude conditional contexts containing this axiom")
    args = parser.parse_args()
    content = load_content(study_manifests=False)
    assert not content.problems, content.problems
    theory = extract_theory_cnf(content)
    signs = Path(__file__).with_name("ambient.txt").read_text().split()
    assert len(signs) == 121 and len(content.counted_properties) == 273
    keep, clauses = prepare(theory, content.counted_properties, signs, args.unconditional, args.omit)
    print("Surviving candidates", count(theory.nvars, keep, clauses))


if __name__ == "__main__":
    main()
