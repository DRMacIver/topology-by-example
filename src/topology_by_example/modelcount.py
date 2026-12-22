"""Exact (projected) model counting for the pi-Base theory.

The theorems are turned into plain CNF over the pi-Base properties (no auxiliary
variables: ``when => then`` becomes ``~when | then``, distributed into clauses),
so a model is exactly a true/false row over all properties that no theorem
rules out. :func:`count` is a small exact #SAT procedure in the style of
sharpSAT/Cachet: unit propagation, splitting into connected components (which
are counted independently and multiplied), caching of component counts, and
branching on the most frequent variable.

Projected counting (:func:`count` with ``project``) counts the distinct
restrictions of models to a subset of the variables: it branches only on
projected variables, and a component with no projected variable left counts 1
if it is satisfiable (checked with a SAT solver) and 0 otherwise.
"""

from __future__ import annotations

import sys
from dataclasses import dataclass
from typing import Iterable, Sequence

from pysat.solvers import Solver

from .pibase import And, Atom, Formula, Or, PiTheorem, negate

try:
    from ._query import count_models as _native_count_models
except ImportError:
    _native_count_models = None

NATIVE_MODELCOUNT = _native_count_models is not None

Clause = tuple[int, ...]


def formula_cnf(f: Formula, var: dict[str, int]) -> list[frozenset[int]]:
    """CNF of ``f`` by distribution (pi-Base formulas are small)."""
    if isinstance(f, Atom):
        v = var.setdefault(f.property, len(var) + 1)
        return [frozenset({v if f.value else -v})]
    if isinstance(f, And):
        return [c for s in f.subs for c in formula_cnf(s, var)]
    out = [frozenset()]
    for s in f.subs:
        out = [a | b for a in out for b in formula_cnf(s, var)]
    return [c for c in out if not any(-l in c for l in c)]


def theory_cnf(theorems: Iterable[PiTheorem], properties: Iterable[str] = ()) -> tuple[list[Clause], dict[str, int]]:
    """Clauses over property variables (1-based ints), and the property -> variable map.

    ``properties`` are given variables first (so properties in no theorem are counted too)."""
    var: dict[str, int] = {}
    for p in properties:
        var.setdefault(p, len(var) + 1)
    clauses: set[Clause] = set()
    for t in theorems:
        for c in formula_cnf(Or((negate(t.when), t.then)), var):
            clauses.add(tuple(sorted(c, key=abs)))
    # drop subsumed duplicates only (cheap); subsumption in general is not needed for correctness
    return sorted(clauses), var


@dataclass
class Stats:
    nodes: int = 0
    cache_hits: int = 0
    sat_calls: int = 0


class Counter:
    def __init__(self, clauses: Sequence[Clause], nvars: int, project: Iterable[int] | None = None):
        self.clauses = [tuple(c) for c in clauses]
        self.nvars = nvars
        self.project = None if project is None else frozenset(project)
        self.cache: dict[frozenset[Clause], int] = {}
        self.stats = Stats()

    # -- helpers --------------------------------------------------------------

    @staticmethod
    def _propagate(clauses: list[Clause], assigned: set[int]) -> list[Clause] | None:
        """Simplify by unit propagation (``assigned`` gets the forced literals); None on conflict."""
        while True:
            units = [c[0] for c in clauses if len(c) == 1]
            if not units:
                return clauses
            new = set(units)
            if any(-l in new for l in new):
                return None
            assigned |= new
            out = []
            for c in clauses:
                if any(l in new for l in c):
                    continue
                r = tuple(l for l in c if -l not in new)
                if not r:
                    return None
                out.append(r)
            clauses = out

    @staticmethod
    def _components(clauses: list[Clause]) -> list[list[Clause]]:
        parent: dict[int, int] = {}

        def find(x: int) -> int:
            while parent.setdefault(x, x) != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x

        for c in clauses:
            a = find(abs(c[0]))
            for l in c[1:]:
                b = find(abs(l))
                if a != b:
                    parent[b] = a
        groups: dict[int, list[Clause]] = {}
        for c in clauses:
            groups.setdefault(find(abs(c[0])), []).append(c)
        return list(groups.values())

    def _free_weight(self, vars_: Iterable[int]) -> int:
        k = sum(1 for v in vars_ if self.project is None or v in self.project)
        return 1 << k

    def _sat(self, clauses: list[Clause]) -> bool:
        self.stats.sat_calls += 1
        with Solver(name="g4", bootstrap_with=[list(c) for c in clauses]) as s:
            return s.solve()

    # -- counting ---------------------------------------------------------------

    def count(self) -> int:
        """Models over all ``nvars`` variables (or distinct restrictions to the projected ones)."""
        return self._count(list(self.clauses), set(range(1, self.nvars + 1)))

    def _count(self, clauses: list[Clause], vars_: set[int]) -> int:
        assigned: set[int] = set()
        clauses = self._propagate(clauses, assigned)
        if clauses is None:
            return 0
        present = {abs(l) for c in clauses for l in c}
        free = vars_ - present - {abs(l) for l in assigned}
        total = self._free_weight(free)
        for comp in self._components(clauses):
            n = self._component(comp)
            if n == 0:
                return 0
            total *= n
        return total

    def _component(self, comp: list[Clause]) -> int:
        key = frozenset(comp)
        if key in self.cache:
            self.stats.cache_hits += 1
            return self.cache[key]
        self.stats.nodes += 1
        occ: dict[int, int] = {}
        for c in comp:
            for l in c:
                v = abs(l)
                if self.project is None or v in self.project:
                    occ[v] = occ.get(v, 0) + 1
        if not occ:
            n = 1 if self._sat(comp) else 0
        else:
            v = max(occ, key=lambda x: (occ[x], -x))
            vars_ = {abs(l) for c in comp for l in c}
            n = 0
            for lit in (v, -v):
                n += self._count([c for c in comp] + [(lit,)], vars_)
        self.cache[key] = n
        return n


def count_models(clauses: Sequence[Clause], nvars: int, project: Iterable[int] | None = None) -> tuple[int, Stats]:
    if NATIVE_MODELCOUNT and _native_count_models is not None:
        proj = None if project is None else list(project)
        n, nodes, hits, sats = _native_count_models([list(c) for c in clauses], nvars, proj)
        return n, Stats(nodes=nodes, cache_hits=hits, sat_calls=sats)
    sys.setrecursionlimit(max(sys.getrecursionlimit(), 20000))
    c = Counter(clauses, nvars, project)
    n = c.count()
    return n, c.stats


def project_count(theorems: Iterable[PiTheorem], all_properties: Sequence[str], project: Iterable[str] | None = None) -> tuple[int, Stats]:
    """Number of rows over ``all_properties`` consistent with ``theorems``, or of their restrictions to ``project``."""
    clauses, var = theory_cnf(theorems, all_properties)
    proj = None if project is None else [var[p] for p in project]
    return count_models(clauses, len(var), proj)


class Propagator:
    """Fast unit propagation over the theory's CNF (used to close constructed spaces' values)."""

    def __init__(self, theorems: Iterable[PiTheorem], properties: Sequence[str]):
        self.clauses, self.var = theory_cnf(theorems, properties)
        self.name = {v: p for p, v in self.var.items()}
        self.occ: dict[int, list[int]] = {}
        for i, c in enumerate(self.clauses):
            for l in c:
                self.occ.setdefault(-l, []).append(i)  # clauses that lose literal l's negation when l is set

    def close(self, given: dict[str, bool]) -> dict[str, bool] | None:
        """All values forced from ``given`` by unit propagation; None on contradiction."""
        val: dict[int, bool] = {}
        queue: list[int] = []
        for p, b in given.items():
            v = self.var.get(p)
            if v is None:
                continue
            val[v] = b
            queue.append(v if b else -v)
        while queue:
            lit = queue.pop()
            for i in self.occ.get(lit, ()):
                unassigned = None
                n_un = 0
                sat = False
                for l in self.clauses[i]:
                    a = val.get(abs(l))
                    if a is None:
                        n_un += 1
                        unassigned = l
                    elif a == (l > 0):
                        sat = True
                        break
                if sat:
                    continue
                if n_un == 0:
                    return None
                if n_un == 1:
                    val[abs(unassigned)] = unassigned > 0
                    queue.append(unassigned)
        out = dict(given)
        out.update({self.name[v]: b for v, b in val.items()})
        return out


def formulas_count(theorems: Iterable[PiTheorem], all_properties: Sequence[str], formulas: Sequence[Formula]) -> tuple[int, Stats]:
    """Number of distinct value-vectors of ``formulas`` over the models (each formula gets a defined variable)."""
    clauses, var = theory_cnf(theorems, all_properties)
    clauses = list(clauses)
    proj = []
    for f in formulas:
        if isinstance(f, Atom):
            v = var[f.property]
            proj.append(v)  # a negated atom has the same number of distinct values
            continue
        c = len(var) + 1
        var[f"<{f}>"] = c
        proj.append(c)
        # c <-> f, via CNF of f and of its negation
        for cl in formula_cnf(f, var):
            clauses.append(tuple(sorted(cl | {-c}, key=abs)))
        for cl in formula_cnf(negate(f), var):
            clauses.append(tuple(sorted(cl | {c}, key=abs)))
    return count_models(clauses, len(var), proj)
