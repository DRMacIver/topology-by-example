"""Exact sizes of full projections of the recorded theory.

This is a bound for full cubes from above only. A projection passing every
clause set still needs constructions. A failed one gives a signed row that
no space realises (under some certified extra assumption), so its support
is excluded from every full cube. Alternate between choosing coordinates
which avoid the known supports and searching the chosen ones for a new row.
"""

from __future__ import annotations

from contextlib import ExitStack
from dataclasses import dataclass, field
from itertools import combinations
from random import Random

from pysat.card import CardEnc
from pysat.solvers import Solver

from .full_cubes import _missing_projection


def denied_regime(theory, patterns):
    """A clause set that also denies sign patterns such as ``+t0 -radial``.

    It stands for one model of ZFC in which none of the patterns occurs, so
    the caller must justify that model separately.
    """
    clauses = []
    for pattern in patterns:
        signs = pattern.split()
        bad = [s for s in signs if s[0] not in "+-" or s[1:] not in theory.var]
        if bad or not signs:
            raise ValueError(f"not a signed property: {' '.join(bad) or pattern!r}")
        clauses.append(tuple(-theory.var[s[1:]] if s[0] == "+" else theory.var[s[1:]]
                             for s in signs))
    return ("denied",), tuple(theory.zfc_clauses) + tuple(clauses)


def pair_supports(theory, regimes):
    """Supports of size at most three found from pairs of signs.

    A pair is excluded if some assignment to it fails in one of the clause
    sets. Reuse each model for all the pairs it covers. Unit propagation
    from a pair in the unconditional theory then gives most of the triples.
    No witnesses are needed, as a forced sign is an obstruction regardless.
    """
    n = theory.nvars
    axes = sorted(theory.var[p] for p in theory.all_props)
    supports = set()
    for _, clauses in regimes:
        with Solver(name="g4", bootstrap_with=clauses) as sat:
            seen = {x: 0 for v in axes for x in (v, -v)}

            def possible(row):
                if not sat.solve(assumptions=row):
                    return False
                model = [x for x in sat.get_model() if abs(x) <= n]
                mask = sum(1 << (x + n) for x in model)
                for x in model:
                    if x in seen:
                        seen[x] |= mask
                return True

            single = set()
            for v in axes:
                if not all([possible([x]) for x in (v, -v)]):
                    single.add(v)
                    supports.add(frozenset([v]))
            for a, b in combinations([v for v in axes if v not in single], 2):
                if any(not seen[x] >> (y + n) & 1 and not possible([x, y])
                       for x in (a, -a) for y in (b, -b)):
                    supports.add(frozenset((a, b)))
    small = set(supports)
    wanted = set(axes)
    unconditional = next(clauses for guard, clauses in regimes if not guard)
    with Solver(name="g4", bootstrap_with=unconditional) as sat:
        for a, b in combinations(axes, 2):
            if {frozenset([a]), frozenset([b]), frozenset((a, b))} & small:
                continue
            for x in (a, -a):
                for y in (b, -b):
                    _, forced = sat.propagate(assumptions=[x, y])
                    supports.update(frozenset((a, b, abs(z))) for z in forced
                                    if abs(z) in wanted and abs(z) not in (a, b))
    return _minimal(supports)


def _minimal(supports):
    out = set()
    for s in sorted(supports, key=len):
        if not any(frozenset(c) in out for n in range(1, len(s)) for c in combinations(s, n)):
            out.add(s)
    return out


def _classes(live, supports):
    """Partition into classes of pairwise excluded coordinates."""
    adjacent = {v: set() for v in live}
    for s in supports:
        if len(s) == 2 and s <= live:
            a, b = s
            adjacent[a].add(b)
            adjacent[b].add(a)
    left = set(live)
    while left:
        first = min(sorted(left), key=lambda v: len(adjacent[v] & left))
        group, choices = {first}, left & adjacent[first]
        left.discard(first)
        while choices:
            v = max(sorted(choices), key=lambda v: (len(adjacent[v] & choices),
                                                    -len(adjacent[v] & left)))
            group.add(v)
            left.discard(v)
            choices = (choices - {v}) & adjacent[v]
        yield group


@dataclass
class Result:
    upper: int
    # Selections of the maximum size which pass every clause set.
    full: list = field(default_factory=list)
    complete: bool = False
    # Whether the upper bound follows without an assumption on larger sizes.
    proved: bool = True


class Projections(ExitStack):
    def __init__(self, theory, regimes, supports=None):
        super().__init__()
        self.theory = theory
        self.regimes = [(tuple(g), tuple(c)) for g, c in regimes]
        self.names = {v: p for p, v in theory.var.items()}
        self.supports = pair_supports(theory, self.regimes) if supports is None else set(supports)
        self.rows = {}
        with ExitStack() as stack:
            self.solvers = [stack.enter_context(Solver(name="g4", bootstrap_with=c))
                            for _, c in self.regimes]
            self.enter_context(stack.pop_all())

    def _learn(self, index, row, rng):
        """Reduce a contradictory row to an inclusion-minimal one."""
        sat = self.solvers[index]
        if sat.solve(assumptions=row):
            raise AssertionError("the row has a model")
        core = list(sat.get_core() or ())
        rng.shuffle(core)
        for x in list(core):
            if x in core and not sat.solve(assumptions=[y for y in core if y != x]):
                core = list(sat.get_core() or ())
        support = frozenset(map(abs, core))
        if support in self.supports:
            return None
        self.supports.add(support)
        self.rows[support] = {"assumptions": list(self.regimes[index][0]),
                              "forbidden": {self.names[abs(x)]: x > 0 for x in sorted(core, key=abs)}}
        return support

    def obstructions(self, axes, rng, *, count=60):
        """New supports inside the selection, or none if every row has a model.

        Follow random partial rows and contradict a sign as soon as it is
        forced. If this finds nothing, decide the whole projection exactly.
        """
        found = []
        for attempt in range(3 * count):
            index = rng.randrange(len(self.solvers)) if attempt % 4 == 0 else 0
            sat = self.solvers[index]
            row, left = [], set(axes)
            for v in rng.sample(axes, len(axes)):
                if v not in left:
                    continue
                row.append(rng.choice((v, -v)))
                left.discard(v)
                possible, forced = sat.propagate(assumptions=row)
                if not possible:
                    break
                if signs := [x for x in forced if abs(x) in left]:
                    row.append(-rng.choice(signs))
                    break
            if not sat.solve(assumptions=row) and (support := self._learn(index, row, rng)):
                found.append(support)
                if len(found) == count:
                    break
        if found:
            return found
        names = [self.names[v] for v in axes]
        for index, (_, clauses) in enumerate(self.regimes):
            bad, _ = _missing_projection(self.theory, clauses, names)
            if bad is not None:
                support = self._learn(index, [self.theory.lit(p, x) for p, x in bad.items()], rng)
                if support is None:
                    raise AssertionError("a known support was selected")
                return [support]
        return []

    def _selection(self, prefix, allowed):
        """A solver for the selections, and the classes counting their sizes."""
        base = {self.theory.var[p] for p in prefix}
        live = base | {self.theory.var[p] for p in allowed}
        sat = Solver(name="cadical195", bootstrap_with=[[v] for v in base])
        for s in self.supports:
            if s <= live:
                sat.add_clause([-v for v in s])
        possible, forced = sat.propagate()
        if not possible:
            return sat, [], []
        live -= {-x for x in forced if x < 0}
        # The prefix is always present, so a triple through it acts as a pair.
        reduced = {s - base for s in self.supports if s <= live} | self.supports
        groups = list(_classes(live, reduced))
        return sat, sorted(live), groups

    def maximum(self, *, prefix=(), allowed=None, above=0, below=None, seed=0,
                limit=None, common=False):
        """The largest full projection containing the prefix, if it exceeds 'above'.

        Stop after 'limit' selections. The upper bound holds at any stage.
        Use 'below' to skip the easy large sizes. Each decision asks for *at
        least* the current size, so one negative answer covers all of them.
        Until then 'proved' is false and the bound depends on this argument.
        With 'common', continue at the maximum until the listed selections
        have the same intersection as all selections of this size.
        """
        rng = Random(seed)
        allowed = self.theory.all_props if allowed is None else allowed
        sat, live, groups = self._selection(prefix, allowed)
        with sat:
            result = Result(len(groups))
            if not groups:
                # Even the prefix contains a known support (or nothing is left).
                result.upper = -1 if prefix else 0
                result.complete = True
                return result
            if below is not None and below <= result.upper:
                result.upper, result.proved = below - 1, False
            top = self.theory.nvars
            flags = list(range(top + 1, top + len(groups) + 1))
            for flag, group in zip(flags, groups, strict=True):
                sat.add_clause([-flag, *group])
            top += len(groups)
            shared, steps, current = None, 0, None
            while result.upper > above:
                if current != result.upper:
                    current = result.upper
                    enc = CardEnc.atleast(flags, current, top_id=top)
                    top = max(top, enc.nv) + 1
                    for clause in enc.clauses:
                        sat.add_clause([*clause, -top])
                if limit is not None and steps >= limit:
                    return result
                steps += 1
                if not sat.solve(assumptions=[top]):
                    if result.full:
                        break
                    result.upper -= 1
                    result.proved = True
                    continue
                model = sat.get_model()
                axes = [v for v in live if model[v - 1] > 0]
                if found := self.obstructions(axes, rng):
                    for s in found:
                        sat.add_clause([-v for v in s])
                    continue
                result.full.append([self.names[v] for v in axes])
                if not common:
                    break
                shared = set(axes) if shared is None else shared.intersection(axes)
                if not shared:
                    break
                sat.add_clause([-v for v in shared])
            result.complete = True
        return result
