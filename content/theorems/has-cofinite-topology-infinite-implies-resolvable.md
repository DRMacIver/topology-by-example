---
name: 'Infinite cofinite spaces are resolvable'
kind: implication
hypotheses: [has-cofinite-topology, ~finite]
conclusion: resolvable
status: lean
lean: TopologyByExample.ResolvableSpace.of_cofinite
---
## Statement

Every [infinite](../properties/finite.md) space with the
[cofinite topology](../properties/has-cofinite-topology.md)
is [resolvable](../properties/resolvable.md).

## Proof

Choose a sequence of distinct points. Each infinite set meets every
nonempty open set, so the even and odd terms give disjoint dense sets. $\blacksquare$
