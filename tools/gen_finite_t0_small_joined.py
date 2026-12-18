"""Replay the 154-point double cylinder as a labelled finite order."""


import finite_t0_homology_certificates as hom
import gen_finite_t0_small_cores as small


def cylinder():
    left, loop, _ = small.relabel(small.SEIFERT, small.LOOP)
    right, mark, _ = small.relabel(small.BUNDLE, small.MARK)
    n = len(left)
    seam = (1, 2, 7, 11)
    return (left + tuple(m << n for m in right)
            + tuple(left[i] | (right[j] << n) | (m << (n + len(right)))
                    for i, j, m in zip(loop, mark, seam, strict=True)))
