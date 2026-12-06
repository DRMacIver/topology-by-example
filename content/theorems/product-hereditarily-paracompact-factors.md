---
name: Products of nonempty spaces reflect hereditary paracompactness
kind: transfer
operator: product
clauses:
  - [~result.hereditarily-paracompact, arg1.hereditarily-paracompact]
  - [~result.hereditarily-paracompact, arg2.hereditarily-paracompact]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.product_hereditarilyParacompact_left
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilyParacompact_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilyParacompact_right (X := X)⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ satisfies [hereditary paracompactness](../properties/hereditarily-paracompact.md), then both $X$ and $Y$ satisfy hereditary paracompactness.

## Proof

Fixing a point in one factor exhibits the other factor as a retract (in particular, a closed subspace) of $X \times Y$, and the property passes to such subspaces. $\blacksquare$
