"""Finite T₀ split rows data and checks."""


import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_small_cores as small
import gen_finite_t0_split_sphere as split
from gen_finite_t0_small_joined import cylinder
import gen_finite_t0_witnesses as projected


def fibres(order, collapse, base=None):
    if base is None:
        base = small.relabel(small.SEIFERT, small.LOOP)[0]
    for ideal in base:
        points = [i for i, j in enumerate(collapse) if ideal >> j & 1]
        steps, last = projected.dismantle(projected.restrict(order, points))
        [root] = projected.bits(last)
        yield (sum(1 << i for i in points), points[root],
               [(points[x], points[y]) for x, y in steps])
