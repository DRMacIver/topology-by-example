---
name: Closed-point wedges and connected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.connected, ~arg2.connected, result.connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.connected, arg1.connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.connected, arg2.connected]
status: lean
lean: TopologyByExample.ClosedPointWedge.preconnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[connected](../properties/connected.md) if and only if both $X$ and $Y$ are connected.

## Proof

Both summands are continuous images of $X \vee Y$ via the two retractions. Conversely, if $X$ and $Y$ are connected, then $X \vee Y$ is the union of two connected images meeting at the glued point, hence connected.
