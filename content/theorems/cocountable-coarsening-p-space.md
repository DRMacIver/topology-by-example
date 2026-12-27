---
name: 'The cocountable coarsening of a P-space'
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.p-space, result.p-space]
status: lean
lean: TopologyByExample.CocountableAt.preservesP
lean_proof: >-
  fun _ ↦ TopologyByExample.CocountableAt.preservesP (p := Classical.choice)
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md)
of a [P-space](../properties/p-space.md) is a P-space.

## Proof

Any countable intersection of open sets in the coarsening is open in
the original topology. If the intersection contains the chosen point,
so does every member and the complement of the intersection is a
countable union of countable sets. Thus the intersection remains open
in the coarsening. $\blacksquare$
