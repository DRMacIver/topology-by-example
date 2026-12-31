---
name: Weight of countable-dimensional spaces of countable spread under a partition principle
kind: implication
hypotheses: [countable-dimensional, countable-spread]
conclusion: weight-at-most-c
axioms: [continuum-partition]
status: lean
lean: TopologyByExample.ContinuumPartition.spread_dimensional
lean_proof: "@TopologyByExample.ContinuumPartition.spread_dimensional X t h2 a1 h1"
---
## Statement

Under the [partition principle at the continuum](../axioms/continuum-partition.md),
every [countable-dimensional](../properties/countable-dimensional.md)
space of [countable spread](../properties/countable-spread.md) has
[weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

Cover the space by countably many zero-dimensional subspaces. Each has
countable spread, since a discrete subspace of a subspace is discrete in
the original space. Also, each is regular, so every relatively open set
in it is [$\theta$-open](continuum-partition-theta-opens.md) in that subspace.
There are at most $\mathfrak c$ such sets on each piece.

The traces of an open set on the pieces determine it. Hence there are
at most $\mathfrak c^{\aleph_0}=\mathfrak c$ open sets in all. They
form a base. $\blacksquare$
