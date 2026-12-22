"""Certify the beat cores of the bundle attachment and the Higman double."""


import finite_t0_higman_blocks as blocks
from finite_poset_search import upper_sets
import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_small_cores as small

WORD = 1419256000
NS = "TopologyByExample.FinitePoset.BundleAttachment"


def cylinder(double=False):
    data = blocks.aspherical_data()
    hop = data["codes"]["hop"].rows
    # The two minima and the last two maxima in the six-point circle.
    xa = data["embs"]["circleXA"].fwd
    seam = [data["embs"]["xaHopA"].fwd[xa[i]] for i in (0, 1, 4, 5)]
    if double:
        bundle = tuple(hop)
        mark = seam
        seam = [mark[i ^ 1] for i in range(4)]
    else:
        bundle, mark, _ = small.relabel(small.BUNDLE, small.MARK)
    n = len(bundle)
    return bundle + tuple(x << n for x in hop) + tuple(
        bundle[x] | (hop[y] << n) | (m << (n + len(hop)))
        for x, y, m in zip(mark, seam, (1, 2, 7, 11), strict=True)
    )
