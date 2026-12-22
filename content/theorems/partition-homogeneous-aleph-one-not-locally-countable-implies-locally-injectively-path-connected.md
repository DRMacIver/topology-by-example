---
name: 'Homogeneous partition spaces of cardinality $\aleph_1 \ge \mathfrak c$ that are not locally countable are locally injectively path connected'
kind: implication
hypotheses: [partition-topology, homogeneous, cardinality-aleph-one, ~cardinality-less-than-c, ~locally-countable]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.HomogeneousPartition.locallyInjectivelyPathConnected_of_aleph_one
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md) space with a [partition topology](../properties/partition-topology.md). Suppose that $X$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md), has [at least $\mathfrak c$ points](../properties/cardinality-less-than-c.md) and is not [locally countable](../properties/locally-countable.md). Then $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Since $\aleph_1 = |X| \ge \mathfrak c \ge \aleph_1$, the continuum hypothesis holds. Then
[every homogeneous partition space that is not locally countable is locally injectively path connected](ch-partition-homogeneous-not-locally-countable-implies-locally-injectively-path-connected.md). $\blacksquare$
