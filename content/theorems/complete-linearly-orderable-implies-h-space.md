---
name: Completely linearly orderable spaces admit H-space structures
kind: implication
hypotheses: [complete-linearly-orderable]
conclusion: h-space
status: lean
lean: TopologyByExample.completeLinearlyOrderable_admitsHSpace
---
## Statement

Every [completely linearly orderable](../properties/complete-linearly-orderable.md)
space admits an [H-space structure](../properties/h-space.md).

## Proof

Choose a compatible complete linear order. The operation
$(x,y)\mapsto\max\{x,y\}$ has the least element as a two-sided identity.
It is continuous because the inverse image of an open initial ray
is the product of that ray with itself, and the inverse image of an
open final ray consists of the pairs with at least one coordinate in
that ray. $\blacksquare$
