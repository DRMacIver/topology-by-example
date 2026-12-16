---
name: Second category in a closed-point wedge
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.second-category, arg1.second-category, arg2.second-category]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.second-category, arg1.has-isolated-point, result.second-category]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.second-category, arg2.has-isolated-point, result.second-category]
status: lean
lean: TopologyByExample.ClosedPointWedge.meagre
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; exact or_iff_not_imp_left.mpr fun hx hy ↦ h (TopologyByExample.ClosedPointWedge.meagre (of_not_not hx) hy), fun hX hY h ↦ by let := hX; let := hY; exact or_iff_not_imp_left.mpr fun hi hm ↦ h (TopologyByExample.ClosedPointWedge.meagre_left hi hm), fun hX hY h ↦ by let := hX; let := hY; exact or_iff_not_imp_left.mpr fun hi hm ↦ h (TopologyByExample.ClosedPointWedge.meagre_right hi hm)⟩"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md).
If their [wedge](../operators/wedge.md) is of [second category](../properties/second-category.md), then at least one summand is of second category.
Conversely, if either summand is of second category and has no [isolated point](../properties/has-isolated-point.md), then the wedge is of second category.

## Proof

A nowhere dense subset of a subspace is nowhere dense in the ambient space.
Thus if both summands are meagre, their images in the wedge are meagre and cover it.

Conversely, suppose the wedge is meagre. Removing the glued point from either summand leaves an open subspace of the wedge, which is therefore meagre in itself.
If that summand has no isolated point, the removed singleton is closed and nowhere dense in the summand. Adding it back gives a meagre summand. $\blacksquare$
