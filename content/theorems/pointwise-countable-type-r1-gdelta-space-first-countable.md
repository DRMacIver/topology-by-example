---
name: 'First countability when an $R_1$ space of pointwise countable type is a $G_\delta$ space'
kind: implication
hypotheses: [r1, pointwise-countable-type, gdelta-space]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.first_of_type
lean_proof: >-
  @TopologyByExample.Alpha.first_of_type X t h1 h2 (TopologyByExample.Alpha.compactHL (.inr (.inr (.inl h3))))
---
## Statement

Suppose an [$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
is [a $G_\delta$ space](../properties/gdelta-space.md).
Then it is [first countable](../properties/first-countable.md).

## Proof

Closed sets in any compact subspace $K$ are relatively $G_\delta$,
so every open subset of $K$ is a countable union of compact sets
and is Lindelöf. For an open cover of any subset of $K$, lift its
members to open sets in $K$ and cover their union. This proves
hereditary Lindelöfness on $K$. Apply the
[compact subspace test](pointwise-countable-type-compact-subspaces-lindelof.md).
$\blacksquare$
