---
name: Closed-point wedges and arc connected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.arc-connected, ~arg2.arc-connected, result.arc-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.arc-connected, arg1.arc-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.arc-connected, arg2.arc-connected]
status: lean
lean: TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[arc connected](../properties/arc-connected.md) if and only if both $X$ and $Y$ are arc connected.

## Proof

For the forward direction, an injective path in $X \vee Y$ between two points of $X$ cannot enter the open set $Y \setminus \{y_0\}$ without returning twice to the glued point, so it stays inside $X$. Conversely, two points in the same summand are joined by an arc there, and two points in opposite summands are joined by concatenating an arc to the glued point with an arc from it.
