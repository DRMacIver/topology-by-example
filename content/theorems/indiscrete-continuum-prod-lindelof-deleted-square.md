---
name: Lindelöf deleted squares and the continuum indiscrete product
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [~arg1.lindelof-square, result.lindelof-deleted-square]
  - [~result.lindelof-deleted-square, arg1.lindelof-square]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.LindelofDeletedSquare.prod_indiscrete.mpr h,
  fun h ↦ TopologyByExample.LindelofDeletedSquare.prod_indiscrete.mp h⟩
status: lean
lean: TopologyByExample.LindelofDeletedSquare.prod_indiscrete
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) of $X$ has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md)
if and only if $X$ has a [Lindelöf square](../properties/lindelof-square.md).

## Proof

Apply the [indiscrete factor theorem](lindelof-deleted-square-indiscrete.md).
The indiscrete factor has at least two points. $\blacksquare$
