---
name: Lindelöf deleted squares of sums
kind: transfer
operator: sum
clauses:
  - [~result.lindelof-deleted-square, arg1.lindelof-deleted-square]
  - [~arg1.lindelof-deleted-square, ~arg2.lindelof-deleted-square, ~arg1.productively-lindelof, result.lindelof-deleted-square]
exchange: true
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.LindelofDeletedSquare.sum_iff.mp h).1,
  TopologyByExample.LindelofDeletedSquare.sum⟩
status: lean
lean: TopologyByExample.LindelofDeletedSquare.sum
---
## Statement

If a [sum](../operators/sum.md) has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md), both summands have [Lindelöf deleted squares](../properties/lindelof-deleted-square.md).
The converse holds if one summand is [productively Lindelöf](../properties/productively-lindelof.md).

## Proof

Use the [sum criterion](sum-lindelof-deleted-square-criterion.md).
If both summands have Lindelöf deleted squares they are
[Lindelöf](lindelof-deleted-square-implies-lindelof.md). Productive
Lindelöfness of one therefore gives exactly the required mixed product. $\blacksquare$
