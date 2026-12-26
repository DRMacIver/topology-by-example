"""Packing actual inclusions and counting Boolean relaxations.

See notes/subspaces for the distinction between the two bounds. Satisfying
assignments are used only for upper bounds.
"""
from __future__ import annotations

from collections import defaultdict
from functools import lru_cache
import json

from pysat.solvers import Solver

from .. import REPO_ROOT
from ..cube_recipes import replay
from ..finite_sums import EMPTY, EULER, GROUPS, HFPP
from ..profile_dag import OperatorEngine, extract_theory_cnf


def index_rows(rows, ids):
    """One bit set per signed coordinate, indexed by the individual map."""
    width = (len(rows) + 7) // 8
    masks = {s: bytearray(width) for i in ids for s in (i, -i)}
    for j, (_, row) in enumerate(rows):
        offset, bit = j // 8, 1 << (j % 8)
        for lit in row:
            if abs(lit) in ids:
                masks[lit][offset] |= bit
    return defaultdict(int, {s: int.from_bytes(m, 'little') for s, m in masks.items()})


def packing(rows, ids, support):
    """Keep partial rows separated by a known coordinate from every earlier choice."""
    available = (1 << len(rows)) - 1
    order = sorted(range(len(rows)), key=lambda j: -sum(abs(i) in ids for i in rows[j][1]))
    for j in order:
        if available & (1 << j):
            yield j
            different = 0
            for i in rows[j][1]:
                if abs(i) in ids:
                    different |= support[-i]
            available &= different


def distinct(rows, ids, support):
    return sum(1 for _ in packing(rows, ids, support))


def sum_bound(content, props):
    """Nested marked sums. See Wip/Subspaces/MarkedSums and notes/subspaces.

    Each change has three choices, absent from both, present in X only, or
    present in both. The marker and Euler switches are independent on BOTH
    spaces. Identity and empty inclusions give disjoint extra classes.
    """
    certificate = json.loads((REPO_ROOT / 'notes/full-cubes/orbit-h34.json').read_text())
    changes = set(certificate['changes'])
    if (set(certificate) != {'marker', 'changes', 'euler'} or certificate['euler'] is not True
            or not set(GROUPS) <= changes):
        # With both group axes the replay checks finite clopens on every input.
        # In particular it cannot use the repeated compact-open exception.
        raise ValueError('Expected a marked Euler cube with both group axes')
    with OperatorEngine(content, extract_theory_cnf(content)) as engine:
        neutral = replay(engine, certificate)
    if neutral.keys() != changes | {HFPP, EULER}:
        raise ValueError('Unexpected axes in the marked sum certificate')
    axes = sorted(neutral.keys() & set(props))
    laws = {p: neutral[p] for p in axes if p in changes}
    k, d = len(laws), len(axes)
    count = 3**k * 4**(d-k) + 2**d
    if EMPTY in props:
        count += 2**d + 1  # Also include ∅ in ∅.
    return count, axes, laws


def projections(theory, ids):
    """Enumerate a small projection exactly, existentially hiding all other variables."""
    ids = sorted(set(ids))
    with Solver(name='g4', bootstrap_with=sorted(theory.rules)) as solver:
        if ids:
            solver.add_clause([ids[-1], -ids[-1]])
        while solver.solve():
            model = solver.get_model()
            row = tuple(model[i - 1] for i in ids)
            solver.add_clause([-lit for lit in row])
            yield row


def projected_count(theory, ids):
    return sum(1 for _ in projections(theory, ids))


def _indices(bits):
    while bits:
        bit = bits & -bits
        yield bit.bit_length() - 1
        bits ^= bit


def _pair_count(block, conflicts):
    """Exact count of a block's binary relaxation, by residual variable sets.

    Compute implication closure *within* the block first. A pivot fixes all its
    consequences. Any edge from one of those fixed signs to a remaining variable
    would already have forced it. So the remaining problem is the induced graph,
    independent of how we reached that set of variables.
    """
    pos = {v: j for j, v in enumerate(sorted(block))}
    n = len(pos)
    # arcs[sign][variable] is a mask of forced signed literals. A set contains
    # all positive bits first, then all negative ones.
    arcs = [1 << j for j in range(2*n)]
    for v, i in pos.items():
        for signed, src in ((v, i), (-v, n+i)):
            for lit in conflicts.get(signed, ()):
                other = pos.get(abs(lit))
                if other is not None:
                    arcs[src] |= 1 << (other + (n if lit > 0 else 0))
                    arcs[other + (n if lit < 0 else 0)] |= 1 << ((src + n) % (2*n))
    for j, reached in enumerate(arcs):
        for i, mask in enumerate(arcs):
            if mask & (1 << j):
                arcs[i] |= reached

    free = (1 << n) - 1
    forced = [((m >> n) | m) & free for m in arcs]
    for i, m in enumerate(arcs):
        if (m >> n) & m:  # This literal implies a contradiction, so force its opposite.
            other = (i + n) % (2*n)
            if (arcs[other] >> n) & arcs[other]:
                return 0
            free &= ~forced[other]

    neighbours = [forced[i] | forced[i+n] for i in range(n)]

    @lru_cache(maxsize=250_000)
    def count(left):
        if not left:
            return 1
        component = 0
        todo = left & -left
        while todo:
            component |= todo
            frontier = 0
            for i in _indices(todo):
                frontier |= neighbours[i]
            todo = frontier & left & ~component
        if component != left:
            return count(component) * count(left ^ component)
        if left.bit_count() == 1:
            return 2

        def score(i):
            return (forced[i] & left).bit_count() * (forced[i+n] & left).bit_count()

        pivot = max(_indices(left), key=score)
        return count(left & ~forced[pivot]) + count(left & ~forced[pivot+n])

    result = count(free)
    count.cache_clear()
    return result


def block_bound(ids, conflicts, size=160):
    """Multiply counts of disjoint blocks, ignoring all constraints between blocks."""
    if size <= 0:
        raise ValueError('Block size must be positive')
    remaining = set(ids)
    neighbours = {i: {abs(j) for s in (i, -i) for j in conflicts.get(s, ())}
                  for i in remaining}
    bound = 1
    while remaining:
        block = set()
        for _ in range(min(size, len(remaining))):
            i = max(remaining, key=lambda v: (len(neighbours[v] & block),
                                              len(neighbours[v] & remaining), -v))
            remaining.remove(i)
            block.add(i)
        bound *= _pair_count(block, conflicts)
    return bound


def marginal_cubes(variables, rules, props, max_open=132):
    """Partition the counted ordinary models and compute each projected size once."""
    from ..profile_clauses import irredundant_prefix
    from ..profile_dag import exact_model_count, split_cubes

    n = max(variables.values())
    ids = [variables[p] for p in props]
    clauses = irredundant_prefix(tuple(sorted(set(clause))) for _, clause in rules)
    for cube in split_cubes(n, clauses, ids, max_open):
        size, _ = exact_model_count(n, (*clauses, *((i,) for i in cube)), ids)
        if size:
            yield cube, size


def joint_bound(theory, variables, props, cubes):
    """Cover the joint projection by compatible products of marginal cells.

    In each product retain only the relation patterns actually SAT-compatible
    with the two cubes. Count identity inclusions separately, as both ambient
    compactness and emptiness are visible on the chosen projection.
    """
    from . import REL

    if not {'empty-space-property', 'compact'} <= set(props):
        raise ValueError('Counting identity inclusions separately needs emptiness and compactness')
    ids = theory.variables
    patterns = [row for row in projections(theory, (ids[n] for n in REL)) if ids['proper'] in row]
    cells = list(cubes)
    n = max(variables.values())
    bound = sum(size for _, size in cells)
    for ambient, a in cells:
        possible = [r for r in patterns if theory.solver.solve(assumptions=[*ambient, *r])]
        for subspace, b in cells:
            pair = [*ambient, *(i+n if i > 0 else i-n for i in subspace)]
            if theory.solver.solve(assumptions=[*pair, ids['proper']]):
                bound += a * b * sum(theory.solver.solve(assumptions=[*pair, *r])
                                     for r in possible)
    return bound
