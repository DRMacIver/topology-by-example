---
name: 'A cofinite space with a nonconstant path is locally contractible'
kind: implication
hypotheses: [has-cofinite-topology, ~totally-path-disconnected]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.HasCofiniteTopology.localContractible
---
## Statement

A space with the [cofinite topology](../properties/has-cofinite-topology.md) that admits a [nonconstant path](../properties/totally-path-disconnected.md)
is [locally contractible](../properties/locally-contractible.md).

## Proof

Let $X$ be such a space. It has [pointed contractions](cofinite-nonconstant-path-implies-pointed-contractions.md), so
it is [contractible](nonempty-pointed-contractions-contractible.md). It is infinite, since a finite cofinite space is discrete and has only constant paths. Let $U$ be a
nonempty open subset of $X$. Its complement is finite, so $|U| = |X|$, and the subspace topology on $U$ is the
cofinite topology. A bijection between two cofinite spaces [is a homeomorphism](has-cofinite-topology-implies-toronto.md), so $U$ is homeomorphic to $X$ and
is contractible. Thus every open neighbourhood of a point is contractible. $\blacksquare$
