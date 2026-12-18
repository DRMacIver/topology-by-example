---
name: Closed extensions of nondegenerate T₁ spaces fail collectionwise Hausdorffness
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.t1, ~arg1.nondegenerate, ~result.collectionwise-hausdorff]
status: lean
lean: TopologyByExample.ClosedExtension.not_collectionwiseHausdorff
lean_proof: "fun h₁ h₂ ↦ by let := h₁; let := h₂; exact TopologyByExample.ClosedExtension.not_collectionwiseHausdorff"
---
## Statement

The [closed extension](../operators/closed-extension.md) of a
[nondegenerate](../properties/nondegenerate.md) [T₁](../properties/t1.md)
space fails to be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Two distinct points of the original space are closed in the extension
and form a closed discrete pair. Every neighbourhood of either one
contains the new point, so they have no disjoint neighbourhoods.
$\blacksquare$
