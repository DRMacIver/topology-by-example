---
name: Products of nonempty spaces reflect the F-space property
kind: transfer
operator: product
clauses:
  - [~result.f-space, arg1.f-space]
  - [~result.f-space, arg2.f-space]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.product_fSpace_left
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_right (X := X)⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ satisfies [the F-space property](../properties/f-space.md), then both $X$ and $Y$ satisfy the F-space property.

## Proof

Fixing a point in one factor exhibits the other factor as a retract (in particular, a closed subspace) of $X \times Y$, and the property passes to such subspaces. $\blacksquare$
