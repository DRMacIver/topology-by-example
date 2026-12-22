---
value: false
status: lean
lean: TopologyByExample.CantorFan.large_not_metrizable
lean_proof: >-
  TopologyByExample.CantorFan.large_not_metrizable true
---
The points with a countable neighbourhood base are precisely the
points at heights where $w$ vanishes. At such a point the fibre of
the height map is a singleton. This map is closed by
[compactness](compact.md). The preimages of basic neighbourhoods
of the height therefore form a neighbourhood base at the point.

At all other heights the level is an embedded copy of $B$, since one
can divide the coordinates by the nonzero width. No point of $B$ has
a countable neighbourhood base. Indeed, shrinking a proposed base to
basic cylinders uses only countably many indices. A neighbourhood
prescribing the value at a further index contains none of those
cylinders. Thus there is no countable neighbourhood base in the whole
space at any such point. $\blacksquare$
