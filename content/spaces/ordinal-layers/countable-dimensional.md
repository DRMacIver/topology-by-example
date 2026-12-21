---
value: true
status: lean
lean: TopologyByExample.OrdinalLayers.countableDimensional
---
## Proof

Fix a copy $i$ and depth $d$. The layer they determine is the disjoint
union of its ordinal intervals. Indeed any open set in that union
extends to an open set of the whole space by adding $Y$, every other
copy and all points at greater depth in copy $i$. In the
[first openness condition](index.md) at most one index is omitted.
For a map in the third condition the inverse image is open below its
last point, and whenever it contains that last point it contains the
entire interval.

Ordinal intervals have clopen bases given by initial intervals $[0,b]$
and differences $(a,b]$ of these. Thus the countably many layers are
zero-dimensional. Together with the [embedded copy](contains-beta-nat.md)
of the [zero-dimensional space $Y$](../stone-cech-naturals/index.md)
they cover the whole space. $\blacksquare$
