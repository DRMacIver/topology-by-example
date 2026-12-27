---
name: Lindelöf deleted squares and the indiscrete double
kind: transfer
operator: indiscrete-double
clauses:
  - [~arg1.lindelof-square, result.lindelof-deleted-square]
  - [~result.lindelof-deleted-square, arg1.lindelof-square]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.LindelofDeletedSquare.double.mpr h,
  fun h ↦ TopologyByExample.LindelofDeletedSquare.double.mp h⟩
status: lean
lean: TopologyByExample.LindelofDeletedSquare.double
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) of $X$ has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md)
if and only if $X$ has a [Lindelöf square](../properties/lindelof-square.md).

## Proof

Apply the [indiscrete factor theorem](lindelof-deleted-square-indiscrete.md).
The indiscrete factor has at least two points. $\blacksquare$
