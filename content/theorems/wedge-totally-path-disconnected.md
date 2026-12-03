---
name: Closed-point wedges and totally path disconnected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.totally-path-disconnected, ~arg2.totally-path-disconnected, result.totally-path-disconnected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.totally-path-disconnected, arg1.totally-path-disconnected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.totally-path-disconnected, arg2.totally-path-disconnected]
status: lean
lean: TopologyByExample.ClosedPointWedge.totallyPathDisconnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallyPathDisconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyPathDisconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyPathDisconnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[totally path disconnected](../properties/totally-path-disconnected.md) if and only if both $X$ and $Y$ are totally path disconnected.

## Proof

Both inclusions are continuous injections, so any nonconstant path in a summand pushes forward to a nonconstant path in $X \vee Y$. Conversely, composing any path in $X \vee Y$ with both retractions yields constant paths in $X$ and $Y$, which forces the path in $X \vee Y$ to be constant.
