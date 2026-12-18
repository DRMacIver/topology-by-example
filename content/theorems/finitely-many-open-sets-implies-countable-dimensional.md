---
name: Spaces with finitely many open sets are countable-dimensional
kind: implication
hypotheses: [finitely-many-open-sets]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.FiniteOpens.countableDimensional
---
## Statement

Every space with [finitely many open sets](../properties/finitely-many-open-sets.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Partition the space according to membership in the open sets. There
are finitely many possible patterns. On each part every open set of
the original space restricts to either the empty set or the whole
part. Each part therefore has the indiscrete topology and is
zero-dimensional. These finitely many parts form the required
countable cover. $\blacksquare$
