"""Certify the rigid split of the 80-point Seifert order."""


import finite_t0_homology_certificates as hom
import gen_finite_t0_small_cores as small
from finite_poset_constructions import add_maximal_points

WORD = 3835175104


def split():
    """Cut cell 30 into two pieces meeting along a new face."""
    x = list(small.SEIFERT)
    left = x[9] | x[14] | x[65]
    right = x[13]
    assert x[30] == left | right | (1 << 30)
    for j in range(80):
        if j != 30 and x[j] >> 30 & 1:
            x[j] |= 3 << 80
    x[30] = left | (1 << 30) | (1 << 80)
    x.extend([(left & right) | (1 << 80), right | (3 << 80)])
    down, _, perm = small.relabel(x, [])
    _, _, base = small.relabel(small.SEIFERT, [])
    return down, [base.index(i if i < 80 else 30) for i in perm], base.index(30)


def rows():
    core = split()[0]
    return {WORD: core, WORD | 1024: add_maximal_points(core, range(41, 72))}


def joined():
    core, collapse, _ = split()
    loop = small.relabel(small.SEIFERT, small.LOOP)[1]
    bundle, mark, _ = small.relabel(small.BUNDLE, small.MARK)
    n = len(core)
    order = (core + tuple(m << n for m in bundle)
             + tuple(core[collapse.index(i)] | (bundle[j] << n) | (m << (n + len(bundle)))
                     for i, j, m in zip(loop, mark, (1, 2, 7, 11), strict=True)))
    return order, collapse + list(range(80, 154))


def joined_rows():
    order = joined()[0]
    tips = [i for i in range(41, 72) if i != 65] + list(range(118, 144)) + [152, 153]
    return {3298304192: order, 3298305216: add_maximal_points(order, tips)}
