---
name: 'First countability when an $R_1$ space of pointwise countable type has only countable compact subsets'
kind: implication
hypotheses: [r1, pointwise-countable-type, compact-sets-countable]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.first_of_type
lean_proof: >-
  @TopologyByExample.Alpha.first_of_type X t h1 h2 (TopologyByExample.Alpha.compactHL (.inr (.inr (.inr h3))))
---
## Statement

Suppose an [$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).
Then it is [first countable](../properties/first-countable.md).

## Proof

Every subspace of a compact subspace is countable and therefore
Lindelöf. Apply the
[compact subspace test](pointwise-countable-type-compact-subspaces-lindelof.md).
$\blacksquare$
