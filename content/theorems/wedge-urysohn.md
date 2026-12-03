---
name: Closed-point wedges and Urysohn
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.urysohn, ~arg2.urysohn, result.urysohn]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.urysohn, arg1.urysohn]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.urysohn, arg2.urysohn]
status: lean
lean: TopologyByExample.ClosedPointWedge.t25Space_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t25Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t25Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t25Space_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[Urysohn](../properties/urysohn.md) if and only if both $X$ and $Y$ are Urysohn.

## Proof

Both summands embed into $X \vee Y$. Conversely, closures in the two closed summands agree with closures in $X \vee Y$, so pairs of neighbourhoods with disjoint closures paste cleanly across the glued point and remain disjoint between the two open complements.
