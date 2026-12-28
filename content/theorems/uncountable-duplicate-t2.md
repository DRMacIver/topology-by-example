---
name: Hausdorff separation of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [~arg1.t2, result.t2]
status: lean
lean: TopologyByExample.UncountableDuplicate.t2
lean_proof: 'fun _ ↦ TopologyByExample.UncountableDuplicate.t2'
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of a [Hausdorff](../properties/t2.md) space is Hausdorff.

## Proof

The second factor in the defining product is the one-point
compactification of a discrete space, so it is Hausdorff.
The duplicate is a subspace of a product of two Hausdorff spaces. $\blacksquare$
