---
name: Closed-point wedges and locally path connected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.locally-path-connected, ~arg2.locally-path-connected, result.locally-path-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.locally-path-connected, arg1.locally-path-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.locally-path-connected, arg2.locally-path-connected]
status: lean
lean: TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[locally path connected](../properties/locally-path-connected.md) if and only if both $X$ and $Y$ are locally path connected.

## Proof

Retractions carry path-connected neighbourhoods in $X \vee Y$ to path-connected neighbourhoods in $X$ and $Y$. Conversely, unions of path-connected neighbourhoods containing $x_0$ and $y_0$ are path-connected neighbourhoods of the glued point, while non-basepoints have path-connected neighbourhoods inside the open complements of the closed basepoints.
