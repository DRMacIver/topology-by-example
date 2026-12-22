---
name: 'Infinite cofinite spaces are not locally arc connected'
kind: implication
hypotheses: [has-cofinite-topology, ~finite]
conclusion: ~locally-arc-connected
status: lean
lean: TopologyByExample.HasCofiniteTopology.not_locallyArcConnected
---
## Statement

An [infinite](../properties/finite.md) space with the [cofinite topology](../properties/has-cofinite-topology.md) is not [locally arc connected](../properties/locally-arc-connected.md).

## Proof

Let $U$ be a nonempty open subset of such a space. Its complement is finite, so $U$ is infinite, and its subspace
topology is the cofinite topology. So $U$ is [not arc connected](cofinite-infinite-implies-not-arc-connected.md). Hence
no point has an arc connected open neighbourhood. $\blacksquare$
