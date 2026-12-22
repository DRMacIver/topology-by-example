---
name: 'Cofinite spaces with at least $\mathfrak c$ points are locally injectively path connected'
kind: implication
hypotheses: [has-cofinite-topology, ~cardinality-less-than-c]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.HasCofiniteTopology.locallyInjectivelyPathConnected
---
## Statement

A space with the [cofinite topology](../properties/has-cofinite-topology.md) and [at least $\mathfrak c$ points](../properties/cardinality-less-than-c.md) is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Let $U$ be a nonempty open subset of such a space. Its complement is finite, so $U$ has at least $\mathfrak c$ points,
and its subspace topology is the cofinite topology. So $U$ is
[injectively path connected](cofinite-cardinality-at-least-c-implies-injectively-path-connected.md). $\blacksquare$
