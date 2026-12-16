"""Attach two exchanged circles to the Klein bottle and certify the marked orders."""


import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_witnesses as projected
from finite_poset_constructions import add_maximal_points
from gen_finite_t0_klein import KLEIN

CROWN = (1, 2, 4, 13, 22, 35)


def attach(order, joint):
    return CROWN[:-1] + tuple((m << 5) | (3 if i == joint else 0)
                             for i, m in enumerate(order))


HALF = attach(KLEIN, 12)
CORE = attach(HALF, 18)


def rows():
    return {75505792: add_maximal_points(CORE, [0, 5]),
            75506816: add_maximal_points(CORE, [0, 5, *range(14, 22)])}
