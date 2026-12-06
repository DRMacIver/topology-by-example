---
name: Products of nonempty spaces reflect radiality
kind: transfer
operator: product
clauses:
  - [~result.radial, arg1.radial]
  - [~result.radial, arg2.radial]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.product_radial_left
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_radial_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_radial_right (X := X)⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ satisfies [radiality](../properties/radial.md), then both $X$ and $Y$ satisfy radiality.

## Proof

Fixing a point in one factor exhibits the other factor as a retract (in particular, a closed subspace) of $X \times Y$, and the property passes to such subspaces. $\blacksquare$
