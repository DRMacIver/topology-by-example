---
name: Products of nonempty spaces reflect countable tightness
kind: transfer
operator: product
clauses:
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~result.countable-tightness, arg2.countable-tightness]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.product_countablyTight_left
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_countablyTight_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_countablyTight_right (X := X)⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ satisfies [countable tightness](../properties/countable-tightness.md), then both $X$ and $Y$ satisfy countable tightness.

## Proof

Fixing a point in one factor exhibits the other factor as a retract (in particular, a closed subspace) of $X \times Y$, and the property passes to such subspaces. $\blacksquare$
