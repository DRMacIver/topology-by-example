"""Wedge an acyclic space with torsion with an infinite fundamental group example."""

from __future__ import annotations

from pathlib import Path

import gen_finite_t0_doubles as doubles
import gen_finite_t0_extensions as extensions
import gen_finite_t0_wedges as wedges
from gen_finite_t0_wedges import Order, mask, projected, source_code

LEFT = 2048402624
# The label of a maximum in the right summand. In the left we use point 44.
SITES = {
    605037760: 14, 605562048: 53, 2752521408: 11, 2753045696: 32,
    1141908672: 171, 1142432960: 180, 3289916608: 176, 1410868416: 168,
    1678779584: 72, 1679303872: 72, 3826787520: 166, 2090345664: 73,
}
GROUPS = (tuple(SITES)[:4], tuple(SITES)[4:6], tuple(SITES)[6:8],
          tuple(SITES)[8:10], tuple(SITES)[10:])


def target(w: int) -> int:
    """The group coordinates and dimension at most one all become false."""
    assert not w & (1 << 25)
    return w & ~((31 << 22) | (1 << 12))


def previous_sources() -> dict[int, doubles.Source]:
    base = doubles.sources()
    for name in ("FastKlein", "FastHigman"):
        extra = doubles.sources(name)
        assert base.keys().isdisjoint(extra)
        base.update(extra)
    for i, group in enumerate(wedges.RIGHT):
        for w in group:
            v = wedges.target(w)
            assert v not in base
            n = base[wedges.LEFT].points + base[w].points - 1
            base[v] = doubles.Source(n, v, f"FastWedges{i}")
    for i, group in enumerate(extensions.GROUPS):
        for w in group:
            v = extensions.target(w)
            assert v not in base
            down, _, _ = extensions.extend(wedges.source_code(base[w]), extensions.PATHS[w])
            base[v] = doubles.Source(len(down), v, f"FastExtensions{i}")
    return base
