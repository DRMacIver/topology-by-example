---
name: Second category in a closed-point wedge
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.second-category, arg1.second-category, arg2.second-category]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.second-category, arg1.has-isolated-point, result.second-category]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.second-category, arg2.has-isolated-point, result.second-category]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.second-category, ~arg1.connected, arg1.discrete, result.second-category]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.second-category, ~arg2.connected, arg2.discrete, result.second-category]
status: lean
lean: TopologyByExample.ClosedPointWedge.meagre
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; exact or_iff_not_imp_left.mpr fun hx hy ↦ h (TopologyByExample.ClosedPointWedge.meagre (of_not_not hx) hy), fun hX hY h ↦ by let := hX; let := hY; exact or_iff_not_imp_left.mpr fun hi hm ↦ h (TopologyByExample.ClosedPointWedge.meagre_left hi hm), fun hX hY h ↦ by let := hX; let := hY; exact or_iff_not_imp_left.mpr fun hi hm ↦ h (TopologyByExample.ClosedPointWedge.meagre_right hi hm), fun hX hY h hc ↦ by let := hX; let := hY; let := hc; exact or_iff_not_imp_left.mpr fun hi hm ↦ h (TopologyByExample.ClosedPointWedge.meagre_left_of_connected hi hm), fun hX hY h hc ↦ by let := hX; let := hY; let := hc; exact or_iff_not_imp_left.mpr fun hi hm ↦ h (TopologyByExample.ClosedPointWedge.meagre_right_of_connected hi hm)⟩"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md).
If their [wedge](../operators/wedge.md) is of [second category](../properties/second-category.md), then at least one summand is of second category.
Conversely, if either summand is of second category and has no [isolated point](../properties/has-isolated-point.md), then the wedge is of second category.
The same holds if either summand is of second category, [connected](../properties/connected.md) and not [discrete](../properties/discrete.md).

## Proof

A nowhere dense subset of a subspace is nowhere dense in the ambient space.
Thus if both summands are meagre, their images in the wedge are meagre and cover it.

Conversely, suppose the wedge is meagre. Removing the glued point from either summand leaves an open subspace of the wedge, which is therefore meagre in itself.
The removed singleton is closed in the summand. If it is not open there, it is nowhere dense in the summand, and adding it back gives a meagre summand.
It is not open if the summand has no isolated point. It is also not open if the summand is connected and not discrete: a singleton that is open and closed in a connected space is the whole space, and a one-point space is discrete. $\blacksquare$
