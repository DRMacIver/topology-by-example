"""Rows resolved pending other rows, by passing to the T0 quotient.

A non-T0 row ``r`` is *pending* when its existence is equivalent to the existence of one of a set
of T0 rows. Write ``Q(r)`` for the T0 rows that the Kolmogorov quotient of a space with row ``r``
can have. The row is pending when, for every ``q`` in ``Q(r)`` and every space with row ``q``, one
of the verified blow-ups of that space (such as its product with the two-point indiscrete space)
has row ``r`` again. Then

    a space with row r exists  iff  a space with some row in Q(r) exists.

Usually ``Q(r)`` is a single row. When it is empty the transfer theorems already rule ``r`` out,
so it is *excluded* instead of pending. The rows in ``Q(r)`` are T0 and T0 rows are never pending,
so resolutions cannot be circular.

Everything is a SAT query over the Lean-verified theory and operator transfer theorems. The only
source of new pending rows is therefore a new theorem. :class:`T0Reduction` answers for single
rows. :func:`pending_cubes` finds partial assignments all of whose rows are pending or excluded,
for property sets with too many rows to list. Each cube is certified and together they can miss
rows, so the resulting counts never overstate what is resolved.
"""

from __future__ import annotations

import random
from dataclasses import dataclass
from typing import TYPE_CHECKING, Sequence

from pysat.solvers import Solver

if TYPE_CHECKING:
    from .profile_dag import Clause, OperatorEngine, ProfileBits

QUOTIENT = "kolmogorov-quotient"
#: Operators sending a T0 space to a non-T0 space with the same T0 quotient.
BLOW_UPS = (
    "indiscrete-double",
    "single-point-blowup",
    "indiscrete-countable-prod",
    "single-point-countable-blowup",
    "indiscrete-continuum-prod",
    "single-point-continuum-blowup",
    "indiscrete-power-prod",
    "single-point-power-blowup",
    "indiscrete-super-prod",
    "single-point-super-blowup",
)

PENDING = "pending"
EXCLUDED = "excluded"


class T0Reduction:
    """Decide which non-T0 rows over ``props`` (inside ``ambient``) are pending or excluded."""

    def __init__(self, engine: OperatorEngine, props: Sequence[str], ambient: Sequence[str] = ()):
        from .profile_dag import _shift_clauses, _unary_transfer_clauses

        th = engine.theory
        self.theory = th
        self.props = tuple(props)
        self.ambient = tuple(ambient)
        self.vars = [th.var[p] for p in self.props]
        n = self.n = th.nvars
        zfc = list(th.zfc_clauses)
        amb = [cl[0] for cl in th.ambient_units(ambient)]

        def shift(lit: int, k: int) -> int:
            return lit + k if lit > 0 else lit - k

        # Copy 0 is a space X with the row, copy 1 its T0 quotient.
        self._base = [
            *zfc, (-th.var["t0"],), *((a,) for a in amb), *_shift_clauses(zfc, n),
            *_unary_transfer_clauses(engine, QUOTIENT, 0, n, own_only=True),
        ]
        clauses = list(self._base)
        # Copy 2 is an arbitrary space Z with the same row as the quotient. Its values
        # outside `props` can differ, so the blow-ups have to work for all of them.
        z, top = 2 * n, 3 * n
        clauses += _shift_clauses(zfc, z)
        for v in self.vars:
            clauses += [(-(v + n), v + z), (v + n, -(v + z))]
        # A quotient outside the study's ambient class gives no row of the study.
        top += 1
        inside = top
        clauses.append((inside, *(-shift(a, z) for a in amb)))
        # One further copy per blow-up. Some coordinate must differ from X in each of them.
        for op in BLOW_UPS:
            if op not in engine.operators:
                continue
            y = top
            top += n
            clauses += _shift_clauses(zfc, y)
            clauses += _unary_transfer_clauses(engine, op, z, y, own_only=True)
            differs = [-inside]
            for v in self.vars:
                top += 1
                clauses += [(-top, v, v + y), (-top, -v, -(v + y))]
                differs.append(top)
            differs += [-shift(a, y) for a in amb]
            clauses.append(tuple(differs))
        self._possible = Solver(name="g4", bootstrap_with=self._base)
        self._independent = Solver(name="g4", bootstrap_with=clauses)

    @classmethod
    def build(cls, engine: OperatorEngine, props: Sequence[str],
              ambient: Sequence[str] = ()) -> T0Reduction | None:
        """``None`` when the rows do not record T0, all are T0, or the operators are absent."""
        if ("t0" not in props or "t0" in ambient or QUOTIENT not in engine.operators
                or not any(op in engine.operators for op in BLOW_UPS)):
            return None
        return cls(engine, props, ambient)

    def close(self) -> None:
        self._possible.delete()
        self._independent.delete()

    def __enter__(self) -> T0Reduction:
        return self

    def __exit__(self, *_exc) -> None:
        self.close()

    def literals(self, bits: ProfileBits) -> list[int]:
        return [v if (bits >> i) & 1 else -v for i, v in enumerate(self.vars)]

    def classify(self, literals: Sequence[int]) -> str | None:
        """``PENDING`` or ``EXCLUDED`` if every row extending ``literals`` is resolved."""
        # The solvers hold non-T0 rows only, so they would settle a T0 row vacuously.
        if -self.theory.var["t0"] not in literals or self._independent.solve(assumptions=list(literals)):
            return None
        possible = self._possible.solve(assumptions=list(literals))
        return PENDING if possible else EXCLUDED

    def targets(self, bits: ProfileBits, limit: int = 64) -> tuple[list[ProfileBits], bool]:
        """The possible rows of the T0 quotient, and whether the list is complete."""
        n = self.n
        found: list[ProfileBits] = []
        units = [(lit,) for lit in self.literals(bits)]
        with Solver(name="g4", bootstrap_with=[*self._base, *units]) as solver:
            while solver.solve():
                if len(found) == limit:
                    return sorted(found), False
                model = solver.get_model()
                row = [model[v + n - 1] > 0 for v in self.vars]
                found.append(sum(1 << i for i, value in enumerate(row) if value))
                solver.add_clause([-(v + n) if value else v + n for v, value in zip(self.vars, row)])
        return sorted(found), True

    def certified_cube(self, literals: Sequence[int], rng: random.Random,
                       solver: Solver) -> tuple[int, ...] | None:
        """Shrink a full row to a minimal cube on which ``solver`` stays unsatisfiable."""
        if solver.solve(assumptions=list(literals)):
            return None
        core = list(solver.get_core() or [])
        for lit in rng.sample(core, len(core)):
            if lit in core and not solver.solve(assumptions=[x for x in core if x != lit]):
                core = list(solver.get_core() or [])
        return tuple(sorted(core, key=abs))


@dataclass(frozen=True)
class PendingCubes:
    """Clauses blocking certified cubes of non-T0 rows, separated by what was proved."""

    excluded: tuple[Clause, ...] = ()
    pending: tuple[Clause, ...] = ()

    @property
    def clauses(self) -> tuple[Clause, ...]:
        return self.excluded + self.pending

    def blocks(self, literals: set[int]) -> bool:
        """Whether a complete row lies in one of the cubes."""
        return any(all(-lit in literals for lit in cl) for cl in self.clauses)


def pending_cubes(engine: OperatorEngine, props: Sequence[str], ambient: Sequence[str] = (), *,
                  patience: int = 4_000, max_cubes: int = 1_000, seed: int = 0) -> PendingCubes:
    """Search for cubes of pending and excluded rows until ``patience`` samples in a row fail.

    The search depends only on the theory and the seed, never on the clock, so measuring the
    same content twice gives the same answer.
    """
    reduction = T0Reduction.build(engine, props, ambient)
    if reduction is None:
        return PendingCubes()
    th = engine.theory
    not_t0 = -th.var["t0"]
    rng = random.Random(seed)
    excluded: list[Clause] = []
    pending: list[Clause] = []
    with reduction, Solver(name="g4", bootstrap_with=[
        *th.zfc_clauses, (not_t0,), *th.ambient_units(ambient)
    ]) as rows:
        misses = 0
        while misses < patience and len(excluded) + len(pending) < max_cubes:
            rows.set_phases([v * rng.choice((1, -1)) for v in range(1, th.nvars + 1)])
            fixed = rng.sample(reduction.vars, min(len(reduction.vars), rng.choice((0, 3, 6, 12))))
            if not rows.solve(assumptions=[v * rng.choice((1, -1)) for v in fixed]) and not rows.solve():
                break
            model = rows.get_model()
            row = [model[v - 1] for v in reduction.vars]
            # Prefer an outright exclusion, which is the stronger statement.
            for solver, out in ((reduction._possible, excluded), (reduction._independent, pending)):
                cube = reduction.certified_cube(row, rng, solver)
                if cube is not None:
                    clause = (th.var["t0"], *(-lit for lit in cube if lit != not_t0))
                    out.append(clause)
                    rows.add_clause(clause)
                    misses = 0
                    break
            else:
                misses += 1
    return PendingCubes(tuple(excluded), tuple(pending))
