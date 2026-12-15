"""Rigidify connected witnesses with maximal points and short pendant paths."""

from __future__ import annotations

from pathlib import Path

import gen_finite_t0_doubles as doubles
import gen_finite_t0_witnesses as projected
from finite_poset_search import upper_sets
from gen_finite_t0_wedges import Order, mask, source_code

# Indices in the current order at each step. Each path adds a new minimum
# at the front and a new maximum at the end of the linear extension.
PATHS = {
    68691072: (27, 30, 51),
    2149065856: (18, 26),
    2753044672: (11, 13),
    3344441536: (5, 18),
    2182619136: (42, 45, 44, 49, 51, 51, 80, 83, 82, 93, 96, 135, 138, 141, 145, 149),
}
GROUPS = (tuple(PATHS)[:4], tuple(PATHS)[4:])


def target(w: int) -> int:
    """Turn on rigidity, abelian automorphism group, semiregularity and HFPP."""
    return w | 192 | 1024 | (1 << 20)


def extend(a: Order, path: tuple[int, ...]) -> tuple[Order, list[tuple[int, int]], list[int]]:
    up = upper_sets(a)
    maxima = sum(u for u in up if u.bit_count() == 1)
    sites = [i for i, u in enumerate(up)
             if any(not u & maxima & ~v and not (v >> i) & 1 for v in up)]
    d = a + tuple(a[j] | (1 << (len(a) + i)) for i, j in enumerate(sites))
    offset = len(path)
    steps = [(len(a) + i + offset, j + offset) for i, j in enumerate(sites)]
    for i in path:
        assert upper_sets(d)[i] == 1 << i
        offset -= 1
        d = (1,) + tuple((x << 1) | ((x >> i) & 1) for x in d) + (1 | (2 << len(d)),)
        # Delete the leaf before its support. Earlier steps are shifted by
        # the number of minima that still have to be prepended.
        steps.extend([(offset, i + 1 + offset), (len(d) - 1 + offset, offset)])
    return d, steps[::-1], [i + len(path) for i in range(len(a))]
