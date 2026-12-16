"""Certify full profiles of the Seifert order and its beat extensions."""


import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_small_cores as small
from finite_poset_constructions import add_maximal_points

CORE, _, PERM = small.relabel(small.SEIFERT, small.LOOP)
TURN = tuple(PERM.index(small.DECK[i]) for i in PERM)


def rows():
    # Add an upper leaf at each rank-two point to separate the lower
    # points by maximal neighbourhoods. Repeat an orbit of leaves to
    # retain the free action while introducing noncommuting symmetries.
    tips = list(range(40, 70))
    return {
        3833602176: CORE,
        3833602048: add_maximal_points(CORE, list(range(5)) * 2),
        3834650816: add_maximal_points(CORE, [0]),
        3834650752: add_maximal_points(CORE, [0, 0]),
        3833603200: add_maximal_points(CORE, tips),
        3833603072: add_maximal_points(CORE, tips + list(range(40, 45))),
        3834651840: add_maximal_points(CORE, tips + [0]),
    }
