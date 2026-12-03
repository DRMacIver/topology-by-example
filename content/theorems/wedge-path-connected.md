---
name: Closed-point wedges and path connected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.path-connected, ~arg2.path-connected, result.path-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.path-connected, arg1.path-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.path-connected, arg2.path-connected]
status: lean
lean: TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[path connected](../properties/path-connected.md) if and only if both $X$ and $Y$ are path connected.

## Proof

Both summands are continuous images of $X \vee Y$ via the two retractions. Conversely, if $X$ and $Y$ are path connected, every point of $X \vee Y$ can be joined by a path within its summand to the glued point, so any two points are joined through the glued point.
