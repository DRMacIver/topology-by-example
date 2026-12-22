---
name: Partition spaces with two unequal large parts
kind: general
concerns:
  properties: [partition-topology, homogeneous, cardinality-at-most-c, has-isolated-point,
    locally-injectively-path-connected, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.PartitionTopologySpace.two_parts
---
## Statement

For every cardinal $\kappa>\mathfrak c$ there is a
[partition space](../properties/partition-topology.md) of size $\kappa$
with parts of sizes $\mathfrak c$ and $\kappa$.
It is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
and has [no isolated points](../properties/has-isolated-point.md).
It fails both [homogeneity](../properties/homogeneous.md) and the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Over a discrete two-point space take
[indiscrete fibres of the prescribed sizes](indiscrete-fibres-prescribed-sizes.md).
Their sum has cardinality $\kappa$. Both fibres are open and each
has at least $\mathfrak c$ points, so the
[local injective path criterion](indiscrete-fibres-local-injective-paths.md)
applies. Neither contains an isolated point. The different sizes
[preclude homogeneity](indiscrete-fibres-homogeneity.md).
Choosing a fixed-point-free permutation on each fibre gives
[a homeomorphism without fixed points](indiscrete-fibres-fixed-points.md).
$\blacksquare$
