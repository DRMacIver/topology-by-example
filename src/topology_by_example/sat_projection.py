"""Exact existential projection of the unconditional property CNF.

Eliminate variables by resolution without enumerating the surviving rows.
For a pivot v, write the incident clauses as v ∨ A and ¬v ∨ B. An assignment
of the other coordinates fails to extend exactly when it falsifies some A
and some B, i.e. falsifies a resolvent A ∨ B. A one-sided pivot places no
restriction on the remaining variables. At every step we can discard clauses
implied by the rest. These operations preserve all models on the retained
coordinates, including those with no known topological realization.
"""
from __future__ import annotations

from collections import defaultdict
from collections.abc import Iterable, Sequence
from pathlib import Path

from pysat.solvers import Solver

from .profile_dag import Clause, TheoryCNF


def _trim(candidates: Iterable[frozenset[int]], fixed=()) -> set[frozenset[int]]:
    """Drop tautologies and consequences of the fixed clauses and earlier survivors."""
    keep: set[frozenset[int]] = set()
    with Solver(name="m22", bootstrap_with=fixed) as solver:
        for clause in sorted(candidates, key=lambda c: (len(c), sorted(c))):
            if solver.solve(assumptions=[-x for x in clause]):
                solver.add_clause(list(clause))
                keep.add(clause)
    return keep


def _minimize(clauses: set[frozenset[int]]) -> tuple[Clause, ...]:
    """Shorten to prime implicates and remove redundant clauses, longest first."""
    shortened: set[Clause] = set()
    with Solver(name="m22", bootstrap_with=clauses) as solver:
        for clause in clauses:
            keep = sorted(clause, key=abs)
            for x in tuple(reversed(keep)):
                if not solver.solve(assumptions=[-y for y in keep if y != x]):
                    keep.remove(x)
            shortened.add(tuple(keep))
    # Assume every live selector except the one under test. A removed
    # selector occurs only negatively, so it can always be switched off.
    first = 1 + max((abs(x) for cl in shortened for x in cl), default=0)
    live = dict(enumerate(sorted(shortened, key=lambda c: (len(c), c)), first))
    with Solver(name="m22") as solver:
        for key, clause in live.items():
            solver.add_clause([-key, *clause])
        for key in reversed(tuple(live)):
            others = [k for k in live if k != key]
            if not solver.solve(assumptions=others + [-x for x in live[key]]):
                del live[key]
    return tuple(live.values())


def eliminate(clauses: Iterable[Clause], keep: Iterable[int]) -> tuple[Clause, ...]:
    """Forget variables outside keep. Use the original positive, one-based indices."""
    keep = set(keep)
    source = {frozenset(c) for c in clauses}
    if any(x <= 0 for x in keep) or any(0 in c for c in source):
        raise ValueError("Expected positive variable indices and nonzero literals")
    live = _trim(source)
    todo = {abs(x) for c in live for x in c} - keep
    while todo:
        at = defaultdict(list)
        for clause in live:
            for x in clause:
                at[x].append(clause)

        def cost(x: int) -> tuple[int, int, int]:
            pos, neg = len(at[x]), len(at[-x])
            return pos * neg, -pos - neg, x

        v = min(todo, key=cost)
        todo.remove(v)
        pos, neg = at[v], at[-v]
        live.difference_update(pos, neg)
        if pos and neg:
            left = [c - {v} for c in pos]
            right = [c - {-v} for c in neg]
            resolvents = {a | b for a in left for b in right if not any(-x in a for x in b)}
            live.update(_trim(resolvents - live, live))
        # Old clauses can become redundant as shorter resolvents appear.
        if len(todo) % 32 == 0:
            live = _trim(live)
    return _minimize(live)


def project_zfc(theory: TheoryCNF, properties: Sequence[str]) -> TheoryCNF:
    """Return a densely numbered CNF in the desired order, with no conditional clauses."""
    props = tuple(properties)
    var = {name: i + 1 for i, name in enumerate(props)}
    if len(var) != len(props):
        raise ValueError("Repeated projection coordinate")
    renumber = {theory.var[p]: v for p, v in var.items()}
    result = eliminate(theory.zfc_clauses, renumber)
    # Recheck each retained clause independently in the unprojected theory.
    with Solver(name="g4", bootstrap_with=theory.zfc_clauses) as solver:
        for clause in result:
            if solver.solve(assumptions=[-x for x in clause]):
                raise RuntimeError(f"Unjustified resolvent {clause}")
    remapped = tuple(
        tuple(renumber[x] if x > 0 else -renumber[-x] for x in clause)
        for clause in result
    )
    return TheoryCNF(props, var, remapped, {})


def write_cnf(theory: TheoryCNF, path: Path) -> None:
    """DIMACS with a comment giving the property ID of every variable, even free ones."""
    with path.open("w", encoding="utf8") as f:
        for name in theory.all_props:
            print("c", theory.var[name], name, file=f)
        print("p cnf", theory.nvars, len(theory.zfc_clauses), file=f)
        for clause in theory.zfc_clauses:
            print(*clause, 0, file=f)


def checked_slice(source: TheoryCNF, reduced: TheoryCNF, ambient: Sequence[str],
                  limit: int) -> list[int]:
    """Compare the two projections on a small slice, failing on truncation."""
    fixed = {literal.removeprefix("~") for literal in ambient}
    if not fixed <= reduced.var.keys():
        raise ValueError("An assumption is outside the projection")
    coords = [p for p in reduced.all_props if p not in fixed]
    rows, truncated = reduced.enumerate_models(coords, ambient, limit=limit)
    if truncated:
        raise ValueError(f"More than {limit} assignments in the requested slice")
    other, truncated = source.enumerate_models(coords, ambient, limit=limit)
    if truncated or sorted(other) != sorted(rows):
        raise RuntimeError("The source and the reduced CNFs disagree")
    return sorted(rows)


def main() -> None:
    from argparse import ArgumentParser
    from itertools import product

    from .content import load_content

    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--properties", type=Path, required=True, help="whitespace-separated IDs")
    parser.add_argument("--split", nargs="*", default=[], help="also retain and count each sign pattern")
    parser.add_argument("--out", type=Path, required=True, help="output DIMACS path")
    args = parser.parse_args()
    content = load_content()
    if content.problems:
        raise ValueError(content.problems[:10])
    from .profile_dag import extract_theory_cnf

    props = args.properties.read_text().split() + args.split
    if not props or set(props) - content.properties.keys():
        parser.error("expected a nonempty list of known property IDs")
    reduced = project_zfc(extract_theory_cnf(content), props)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    write_cnf(reduced, args.out)
    total, backend = reduced.count_zfc()
    print(f"{len(props)} properties, {len(reduced.zfc_clauses)} clauses, {total} models ({backend})")
    if args.split:
        subtotal = 0
        for ambient in product(*[(p, "~" + p) for p in args.split]):
            n, _ = reduced.count_zfc(ambient=ambient)
            print(*ambient, n)
            subtotal += n
        if subtotal != total:
            raise RuntimeError("Counts by sign do not sum to the total")


if __name__ == "__main__":
    main()
