---
name: Homogeneity of partition spaces with local injective paths
kind: implication
hypotheses: [partition-topology, locally-injectively-path-connected, ~has-isolated-point, cardinality-at-most-c]
conclusion: homogeneous
status: lean
lean: TopologyByExample.PartitionTopologySpace.homogeneous_of_local_paths
---
## Statement

A [partition space](../properties/partition-topology.md) of
[cardinality at most the continuum](../properties/cardinality-at-most-c.md)
is [homogeneous](../properties/homogeneous.md) if it is
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
and has [no isolated points](../properties/has-isolated-point.md).

## Proof

Each part is open. For any point in the part there is an open,
injectively path connected neighbourhood contained in that part.
The neighbourhood contains at least two points, so the image of
an injective path in it has cardinality $\mathfrak c$. Consequently
every part has cardinality exactly $\mathfrak c$.

The parts are the fibres of the map to the discrete Kolmogorov
quotient. Since this quotient is homogeneous and all fibres have
equal size, [the whole space is homogeneous](indiscrete-fibres-homogeneity.md).
The [two-part examples](partition-two-unequal-large-parts.md)
show that the cardinal bound is sharp. $\blacksquare$
