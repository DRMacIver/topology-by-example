"""Certify a rigid semiregular witness from the aspherical Higman block model."""

from __future__ import annotations


import finite_t0_higman_blocks as blocks
from finite_poset_search import upper_sets
import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite


WORD = 2090345664
NAMESPACE = "TopologyByExample.FinitePoset.FastHigman"


def extension(core: tuple[int, ...]) -> tuple[int, ...]:
    """Separate principal upsets by the maximal points above them."""
    up = upper_sets(core)
    maxima = sum(u for u in up if u.bit_count() == 1)
    # If i is not above j but every maximum above i lies above j,
    # a new point immediately above i distinguishes their upsets.
    sites = [i for i, u in enumerate(up)
             if any(not u & maxima & ~v and not (v >> i) & 1 for v in up)]
    # Mark one block to break the cyclic symmetry.
    assert 33 not in sites
    sites.append(33)
    return core + tuple(core[j] | (1 << (len(core) + i)) for i, j in enumerate(sites))
