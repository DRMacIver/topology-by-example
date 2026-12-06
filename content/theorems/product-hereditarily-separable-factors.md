---
name: Products of nonempty spaces reflect hereditary separability
kind: transfer
operator: product
clauses:
  - [~result.hereditarily-separable, arg1.hereditarily-separable]
  - [~result.hereditarily-separable, arg2.hereditarily-separable]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.product_hereditarilySeparable_left
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilySeparable_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilySeparable_right (X := X)⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ satisfies [hereditary separability](../properties/hereditarily-separable.md), then both $X$ and $Y$ satisfy hereditary separability.

## Proof

Fixing a point in one factor exhibits the other factor as a retract (in particular, a closed subspace) of $X \times Y$, and the property passes to such subspaces. $\blacksquare$
