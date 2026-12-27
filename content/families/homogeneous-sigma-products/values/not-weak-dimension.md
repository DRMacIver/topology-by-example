---
property: weakly-infinite-dimensional
value: false
when: [hausdorff, path-connected]
status: lean
lean: TopologyByExample.HomogeneousSigma.not_weak_dimension
---
Choose countably many distinct coordinates. The
[closed sector](../results/sectors.md) on these coordinates is a
copy of $X^{\mathbb N}$. The path connected Hausdorff space $X$
contains two distinct points joined by a path, so
[its countable power fails weak infinite-dimensionality](../../../theorems/countable-power-not-wid-of-not-tpd.md).
Intersecting partitions with a closed subspace shows that weak
infinite-dimensionality passes to closed subspaces. $\blacksquare$
