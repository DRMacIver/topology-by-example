"""Certify the full profile of the double cylinder on the marked circles."""


import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_seifert_rows as seifert
import gen_finite_t0_small_cores as small
from gen_finite_t0_small_joined import cylinder
from finite_poset_constructions import add_maximal_points

WORD = 3297779904


def rows():
    core = cylinder()
    # Separate maximal neighbourhoods by upper leaves. The seam already
    # separates point 63, and its two lower points need leaves of their own.
    tips = [i for i in range(40, 70) if i != 63] + list(range(116, 142)) + [150, 151]
    return {WORD: core, WORD | 1024: add_maximal_points(core, tips)}


def free_map():
    # Retract onto the Seifert side and follow by the free deck map.
    _, loop, _ = small.relabel(small.SEIFERT, small.LOOP)
    _, _, perm = small.relabel(small.BUNDLE, small.MARK)
    retract = list(range(80)) + [loop[small.PROJECTION[i]] for i in perm] + loop
    return tuple(seifert.TURN[i] for i in retract)
