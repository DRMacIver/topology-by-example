---
name: 'Every GO-space is weakly infinite-dimensional'
kind: implication
hypotheses: [go-space]
conclusion: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.weaklyInfiniteDimensional
---
## Statement

Every [GO-space](../properties/go-space.md) is
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

Fix the [two colour classes](go-space-avoidable-partitions.md)
that partitions can avoid. Given a sequence of disjoint closed pairs,
take disjoint open neighbourhoods of the first pair covering the first
colour class and do the same for each later pair with the other colour
class. The complements of these unions are partitions, and already
the first two have empty intersection. $\blacksquare$
