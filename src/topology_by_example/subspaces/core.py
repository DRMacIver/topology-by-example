"""Construct complete small profiles of inclusions by sums, products and extensions.

The order of coordinates is X, Y, image, with the first bit least significant.
Each generated row has a finite derivation from individual maps or finite preorders.
"""
from __future__ import annotations

import csv
from itertools import product

from . import CORE, coordinates
from .bounds import projections

NAMES = coordinates(CORE)
N = len(CORE)
SPACE = (1 << N) - 1
EMPTY, SINGLE, FINITE, DISCRETE, T0, T1, T2, COMPACT, CONNECTED = (1 << i for i in range(N))
OPEN, CLOSED, DENSE, NOWHERE, LOCAL, COMPACT_CLOSURE, PROPER = (
    1 << i for i in range(2*N, len(NAMES)))
IMAGE = (1 << len(NAMES)) - (1 << (2*N))
EMPTY_IMAGE = OPEN | CLOSED | NOWHERE | LOCAL | COMPACT_CLOSURE


def direct_sum(a, b):
    """All image tests are conjunctions except properness. Ignore empty summands."""
    row = (a & b) | ((a | b) & PROPER)
    for shift in (0, N):
        if not ((a | b) & (EMPTY << shift)):
            row &= ~((SINGLE | CONNECTED) << shift)
    return row


def direct_product(a, b):
    """The nonempty factors are subspaces and continuous images of their product."""
    if (a | b) & EMPTY:
        return SPACE | (SPACE << N) | EMPTY_IMAGE | DENSE
    if (a | b) & (EMPTY << N):
        return (a & b & SPACE) | (SPACE << N) | EMPTY_IMAGE | PROPER
    return (a & b) | ((a | b) & (NOWHERE | PROPER))


def _extend(space, generic):
    """Adjoin a new point, either generic (old space closed) or focal (old space open)."""
    if space & EMPTY:
        return SPACE ^ EMPTY
    return (space & (FINITE | T0 | COMPACT)) | CONNECTED | (0 if generic else COMPACT)


def extension(row, *, generic, include):
    """Track the same pair under the two extensions, with or without the new point in Y."""
    x, y = row & SPACE, (row >> N) & SPACE
    ambient = _extend(x, generic)
    small = _extend(y, generic) if include else y
    if generic:
        if include:
            image = DENSE | (row & (OPEN | PROPER))
            if not row & PROPER:
                image |= CLOSED
            if row & OPEN:
                image |= LOCAL
            if x & COMPACT:
                image |= COMPACT_CLOSURE
        else:
            image = PROPER | NOWHERE | (row & (CLOSED | LOCAL | COMPACT_CLOSURE))
            if y & EMPTY:
                image |= OPEN
    elif include:
        image = COMPACT_CLOSURE | (row & (CLOSED | DENSE | PROPER))
        if not row & PROPER:
            image |= OPEN
        if row & CLOSED:
            image |= LOCAL
        if row & NOWHERE and not x & EMPTY:
            image |= NOWHERE
    else:
        image = COMPACT_CLOSURE | PROPER | (row & (OPEN | LOCAL | NOWHERE))
        if y & EMPTY:
            image |= CLOSED
        elif row & DENSE:
            image |= DENSE
    return ambient | (small << N) | image


def _finite_space(up, points):
    """Compute separation and connectedness directly from minimal neighbourhoods."""
    if not points:
        return SPACE
    if points.bit_count() == 1:
        return SPACE ^ EMPTY
    neighbours = {u & points for i, u in enumerate(up) if points & (1 << i)}
    flags = FINITE | COMPACT
    if len(neighbours) == points.bit_count():
        flags |= T0
    if all(u.bit_count() == 1 for u in neighbours):
        flags |= DISCRETE | T1 | T2
    reached = points & -points
    while True:
        old = reached
        for u in neighbours:
            if reached & u:
                reached |= u
        if reached == old:
            break
    if reached == points:
        flags |= CONNECTED
    return flags


def finite(up, subset):
    """A finite preorder via minimal open sets given as integer bitmasks."""
    whole = (1 << len(up)) - 1
    closure = sum(1 << i for i, u in enumerate(up) if u & subset)
    is_open = all(not u & ~subset for i, u in enumerate(up) if subset & (1 << i))
    local = all(not (u & closure & ~subset) for i, u in enumerate(up) if subset & (1 << i))
    image = COMPACT_CLOSURE
    if is_open:
        image |= OPEN
    if local:
        image |= LOCAL
    if subset == closure:
        image |= CLOSED
    if closure == whole:
        image |= DENSE
    if all(u & ~closure for u in up):
        image |= NOWHERE
    if subset != whole:
        image |= PROPER
    return _finite_space(up, whole) | (_finite_space(up, subset) << N) | image


def preorders(n):
    """Transitivity says the least neighbourhood of a neighbour is contained in ours."""
    choices = [[u for u in range(1 << n) if u & (1 << i)] for i in range(n)]
    for up in product(*choices):
        if all(not u & (1 << j) or not v & ~u for u in up for j, v in enumerate(up)):
            yield up


def _row(x, y, image):
    return x | (y << N) | image


def basic_examples():
    """The sixteen infinite inclusions described in notes/subspaces/core.md."""
    line = T0 | T1 | T2 | CONNECTED
    interval = line | COMPACT
    naturals = T0 | T1 | T2 | DISCRETE
    point = SPACE ^ EMPTY
    for x, name in [(line, 'line'), (interval, 'interval'), (naturals, 'discrete naturals'),
                    (interval ^ T2, 'cofinite naturals')]:
        image = OPEN | CLOSED | DENSE | LOCAL | (COMPACT_CLOSURE if x & COMPACT else 0)
        yield _row(x, x, image), ('identity', name)

    closed = CLOSED | LOCAL | COMPACT_CLOSURE
    open_dense = OPEN | DENSE | LOCAL
    for x, y, image, name in [
        (line, naturals, CLOSED | LOCAL | NOWHERE, 'integers in line'),
        (interval, line, open_dense | COMPACT_CLOSURE, 'interior of interval'),
        (interval, naturals, NOWHERE | LOCAL | COMPACT_CLOSURE, 'reciprocals in interval'),
        (interval, point, closed | NOWHERE, 'point in interval'),
        (interval ^ CONNECTED, naturals, open_dense | COMPACT_CLOSURE, 'sequence without its limit'),
        (interval, interval, closed, 'closed half interval'),
        (interval, line, DENSE | COMPACT_CLOSURE, 'open square plus one boundary point'),
        (T0 | T1 | COMPACT, naturals, open_dense | COMPACT_CLOSURE, 'sequence with two limits'),
        (T0 | CONNECTED, point, DENSE, 'upper rays on integers with a top'),
        (interval ^ T2, interval, DENSE | COMPACT_CLOSURE, 'split every point twice'),
        (interval ^ T2, interval, open_dense | COMPACT_CLOSURE, 'split one point twice'),
        (line ^ T2, interval, open_dense, 'split one point infinitely often'),
    ]:
        yield _row(x, y, image | PROPER), ('seed', name)


def attachments(a):
    """Change an exterior fibre or join connected spaces at a single point."""
    x, y, image = a & SPACE, (a >> N) & SPACE, a & IMAGE
    if image & PROPER:
        yield _row(x & ~(T0 | T1 | T2 | DISCRETE | SINGLE), y, image), 'indiscrete twin'
        if x & T1:
            yield _row(x & ~(T1 | T2 | DISCRETE | SINGLE), y, image), 'ordered twin'
    if y & EMPTY or not x & CONNECTED or x & SINGLE:
        return
    if x & T1:
        if image & PROPER:
            yield _row(x, y & ~(SINGLE | CONNECTED), image), 'join copies outside'
            yield _row(x, y, image & ~DENSE), 'interval outside'
            yield _row(x & ~COMPACT, y, image & ~DENSE), 'ray outside'
        signs = (image & ~(DENSE | OPEN)) | PROPER
        yield _row(x & ~T2, y, signs), 'cofinite inside'
        yield _row(x & ~(T2 | COMPACT), y, signs), 'cocountable inside'
    elif image & PROPER and image & (OPEN | CLOSED | NOWHERE):
        yield _row(x & ~(FINITE | COMPACT), y, image & ~DENSE), 'ray outside'


def generate():
    """Construct the closure without consulting a solver or completing a partial row."""
    known = dict(basic_examples())
    for n in range(5):
        for up in preorders(n):
            for subset in range(1 << n):
                known.setdefault(finite(up, subset), ('finite', up, subset))
    agenda = list(known)

    def record(mask, op, *args):
        if mask not in known:
            known[mask] = (op, *args)
            agenda.append(mask)

    # Each unordered pair is considered once, including the self-pairs.
    for j, a in enumerate(agenda):
        for mask, op in attachments(a):
            record(mask, op, a)
        for generic, include in product([False, True], repeat=2):
            record(extension(a, generic=generic, include=include),
                   'closed-extension' if generic else 'open-extension', a, int(include))
        for b in agenda[:j+1]:
            record(direct_sum(a, b), 'sum', a, b)
            record(direct_product(a, b), 'product', a, b)
    return known


def space_possible(x):
    """Nine elementary one-space implications, independent of the full library."""
    return not (
        (x & EMPTY and not x & SINGLE)
        or (x & SINGLE and x & (DISCRETE | FINITE | CONNECTED) != DISCRETE | FINITE | CONNECTED)
        or (x & DISCRETE and not x & T2)
        or (x & T2 and not x & T1)
        or (x & T1 and not x & T0)
        or (x & FINITE and not x & COMPACT)
        or (x & T1 and x & FINITE and not x & DISCRETE)
        or (x & COMPACT and x & DISCRETE and not x & FINITE)
        or (x & CONNECTED and x & DISCRETE and not x & SINGLE))


def compatible(x, y, r):
    """Necessary conditions on a core triple. None of them use the constructors."""
    hereditary = EMPTY | SINGLE | FINITE | DISCRETE | T0 | T1 | T2
    if (x & hereditary) & ~y:
        return False
    if not r & PROPER:
        if x != y or not (r & OPEN and r & CLOSED and r & DENSE):
            return False
    elif x & EMPTY or (x & SINGLE and not y & EMPTY) or (r & CLOSED and r & DENSE):
        return False
    if y & EMPTY and r & EMPTY_IMAGE != EMPTY_IMAGE:
        return False
    if r & (OPEN | CLOSED) and not r & LOCAL:
        return False
    if r & DENSE and r & LOCAL and not r & OPEN:
        return False
    if r & NOWHERE and ((r & OPEN and not y & EMPTY) or (r & DENSE and not x & EMPTY)):
        return False
    if x & COMPACT and not r & COMPACT_CLOSURE:
        return False
    if r & DENSE and r & COMPACT_CLOSURE and not x & COMPACT:
        return False
    if r & CLOSED and bool(r & COMPACT_CLOSURE) != bool(y & COMPACT):
        return False
    if ((x & T2 and y & COMPACT) or (x & T1 and y & FINITE)) and not r & CLOSED:
        return False
    if (x & T1 or (x & FINITE and x & T0)) and y & DISCRETE and not r & LOCAL:
        return False
    if x & DISCRETE and not (r & OPEN and r & CLOSED):
        return False
    if r & DENSE and y & CONNECTED and not x & CONNECTED:
        return False
    if x & CONNECTED and r & PROPER and not y & EMPTY:
        if r & OPEN and r & CLOSED:
            return False
        if y & DISCRETE and (x & T1 or r & CLOSED) and not r & NOWHERE:
            return False
    if y & SINGLE and r & LOCAL and not (r & NOWHERE or r & OPEN):
        return False
    return True


def envelope():
    """Enumerate the elementary upper bound before importing any further exclusions."""
    spaces = [x for x in range(SPACE + 1) if space_possible(x)]
    return {_row(x, y, r) for x, y in product(spaces, repeat=2)
            for r in range(0, IMAGE + 1, 1 << (2*N)) if compatible(x, y, r)}


def candidates(theory):
    ids = [theory.variables[p] for p in NAMES]
    index = {i: j for j, i in enumerate(ids)}
    return {sum(1 << index[i] for i in row if i > 0) for row in projections(theory, ids)}


def core_bounds(theory=None, output=None):
    """Compare the constructive closure, elementary restrictions and full SAT projection."""
    known, possible = generate(), envelope()
    if invalid := known.keys() - possible:
        key = min(invalid)
        raise ValueError(f'Example outside elementary envelope: {key} via {known[key]}')
    if theory is not None:
        projected = candidates(theory)
        if projected != possible:
            raise ValueError(f'SAT and elementary projections disagree: {min(projected ^ possible)}')
    if output:
        writer = csv.writer(output, delimiter='\t', lineterminator='\n')
        writer.writerow(['mask', *NAMES, 'source', 'first', 'second'])
        for k in [*known, *sorted(possible - known.keys())]:
            proof = known.get(k, ('gap',))
            writer.writerow([k, *((k >> i) & 1 for i in range(len(NAMES))),
                             *proof, *([''] * (3 - len(proof)))])
    return len(known), len(possible)
