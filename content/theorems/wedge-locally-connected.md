---
name: Closed-point wedges and locally connected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.locally-connected, ~arg2.locally-connected, result.locally-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.locally-connected, arg1.locally-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.locally-connected, arg2.locally-connected]
status: lean
lean: TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[locally connected](../properties/locally-connected.md) if and only if both $X$ and $Y$ are locally connected.

## Proof

For the forward direction, retractions map connected neighbourhoods of a point in $X \vee Y$ onto connected neighbourhoods inside a prescribed open neighbourhood in the corresponding summand. Conversely, at the glued point one takes the union of connected neighbourhoods of $x_0$ and $y_0$, and away from the glued point one works inside the open complement of the closed basepoint.
