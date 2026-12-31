---
name: 'First countability when an $R_1$ space of pointwise countable type has a $\sigma$-locally finite network'
kind: implication
hypotheses: [r1, pointwise-countable-type, sigma-locally-finite-network]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.first_of_type
lean_proof: >-
  @TopologyByExample.Alpha.first_of_type X t h1 h2 (TopologyByExample.Alpha.compactHL (.inr (.inl h3)))
---
## Statement

Suppose an [$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [a $\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
Then it is [first countable](../properties/first-countable.md).

## Proof

Each locally finite family has only finitely many members meeting
a fixed compact set. The network therefore restricts to a countable
network on each compact subspace. This makes every subspace of
the compact set Lindelöf, since a countable network refines every
open cover and restricts to every subspace. Apply the
[compact subspace test](pointwise-countable-type-compact-subspaces-lindelof.md).
$\blacksquare$
