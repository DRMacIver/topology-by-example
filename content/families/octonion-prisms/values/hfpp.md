---
property: homeomorphism-fixed-point-property
value: true
when: [single]
status: lean
lean: TopologyByExample.OctonionPrisms.hfpp
lean_proof: "(TopologyByExample.OctonionPrisms.hfpp circle o hf).mpr h_single"
---
Removing $(z,t)$ from $P=Y\times I$ leaves the union of the slices
$Y\times\{s\}$ for $s\ne t$ and $\{w\}\times I$ for $w\ne z$.
Both families are nonempty. Each slice is
[connected](connected.md) and meets every slice of the other
family. Thus $P$ has no cut point.

*One cylinder.* The positive-height part of the
[oscillating cylinder](../../../spaces/oscillating-cylinder/index.md)
is a rectangle $I\times(0,1]$. It is dense since the attaching map
onto the base interval is surjective. After deleting any one point,
what remains of this rectangle is still dense in the complement
and path connected, since polygonal paths can avoid the missing
point. The cylinder therefore has no cut point. In the union the
gluing point is the unique cut point, so every homeomorphism fixes it.

*One arc.* The cut points form the arc with its free endpoint
removed. Within this half-open interval the gluing point is the
unique point whose deletion leaves it connected. A homeomorphism
preserves the set of cut points and must fix this endpoint. $\blacksquare$
