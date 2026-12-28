"""Eliminate the auxiliary principles from the clauses on universes.

For these small projections resolution gives every prime implicate. Only
resolvents not already implied by a single shorter clause have to be kept.
A list of mutually incompatible obstructions can certify that even a basis
using arbitrary clauses cannot have fewer members.
"""

from __future__ import annotations

from collections import Counter
from collections.abc import Iterable, Iterator, Sequence
from dataclasses import dataclass
from itertools import combinations

from pysat.solvers import Solver

from .universes import Clause, Pattern, Universe, negate


def _antichain(clauses: Iterable[Clause]) -> list[Clause]:
    """Discard every disjunction containing a strictly smaller one."""
    kept: list[Clause] = []
    for clause in sorted(set(clauses), key=lambda c: (len(c), sorted(c))):
        if not any(d <= clause for d in kept):
            kept.append(clause)
    return kept


def _resolve(clauses: Sequence[Clause], name: str) -> Iterator[Clause]:
    """All non-tautological resolvents on this variable."""
    pos, neg = (name, True), (name, False)
    right = [c - {neg} for c in clauses if neg in c]
    for clause in clauses:
        if pos in clause:
            left = clause - {pos}
            forbidden = negate(left)
            for rest in right:
                if not forbidden & rest:
                    yield left | rest


def prime_implicates(universe: Universe, names: Sequence[str]) -> list[Clause]:
    """The negations of all inclusion-minimal excluded patterns on these names.

    Eliminating x is exact. The clauses requiring x and those requiring
    its negation can be satisfied at once precisely when each cross pair
    satisfies its resolvent. Eliminate cheap variables first. Then saturate
    under resolution on the surviving variables, retaining only minimal
    clauses throughout. Resolution completeness gives all prime implicates.
    """
    clauses = _antichain(universe.clauses)
    drop = set(universe.names).difference(names)
    while drop:
        counts = Counter(lit for clause in clauses for lit in clause)
        x = min(drop, key=lambda n: (counts[n, True] * counts[n, False], n))
        drop.remove(x)
        keep = [c for c in clauses if (x, False) not in c and (x, True) not in c]
        clauses = _antichain([*keep, *_resolve(clauses, x)])
    while True:
        additions = (r for n in names for r in _resolve(clauses, n))
        stronger = _antichain([*clauses, *additions])
        if stronger == clauses:
            return clauses
        clauses = stronger


@dataclass(frozen=True)
class Basis:
    """An irredundant basis and a lower bound on the size of *any* CNF on the same names."""

    primes: list[Clause]
    clauses: list[Clause]
    obstructions: list[Pattern]

    def verify(self, universe: Universe, names: Sequence[str]) -> None:
        """Check both bounds against the original rules, independently of resolution."""
        from .modelcount import count_models

        # Containment in one direction, then equality by projected model counts.
        if any(universe.allows(negate(c)) for c in self.clauses):
            raise ValueError("basis excludes an allowed assignment")
        index = {n: i for i, n in enumerate(names, 1)}
        cnf = [tuple(index[n] if sign else -index[n] for n, sign in c) for c in self.clauses]
        if count_models(cnf, len(names))[0] != universe.count(names=names):
            raise ValueError("basis allows more assignments than the rules")
        # A clause violated at both points would also be violated on their
        # common literals. Those must therefore extend to an allowed point.
        for p in self.obstructions:
            if [n for n, _ in p] != list(names) or universe.allows(p):
                raise ValueError("invalid obstruction")
        for p, q in combinations(self.obstructions, 2):
            if not universe.allows(set(p).intersection(q)):
                raise ValueError("two obstructions can be excluded by the same clause")


def basis(universe: Universe, names: Sequence[str]) -> Basis:
    """Drop redundant clauses, preferring short ones, and seek a matching lower bound.

    Try to violate each retained clause in isolation. Where that is impossible
    allow violations of any prime not already used by a previous obstruction.
    This is a greedy search. Only equality of the verified bounds establishes
    optimality. The chosen obstructions are Boolean assignments, never models
    of set theory.
    """
    primes = prime_implicates(universe, names)
    encoded = {c: tuple(sorted(map(universe.number, c))) for c in primes}

    def violate(clause: Clause, keep: set[Clause]) -> Pattern | None:
        rules = [encoded[c] for c in primes if c in keep and c != clause]
        with Solver(name="g4", bootstrap_with=rules) as solver:
            if not solver.solve(assumptions=[-x for x in encoded[clause]]):
                return None
            model = set(solver.get_model())
            return tuple((n, universe.index[n] in model) for n in names)

    kept = set(primes)
    for c in reversed(primes):
        if violate(c, kept) is None:
            kept.remove(c)
    clauses = [c for c in primes if c in kept]
    used = kept.copy()
    points = []
    for c in clauses:
        point = violate(c, set(primes))
        if point is None:
            point = violate(c, used)
        if point is not None:
            points.append(point)
            used.update(d for d in primes if d.isdisjoint(point))
    result = Basis(primes, clauses, points)
    result.verify(universe, names)
    return result
