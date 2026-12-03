---
name: Closed-point wedges and T₁
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t1, ~arg2.t1, result.t1]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.t1, arg1.t1]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.t1, arg2.t1]
status: lean
lean: TopologyByExample.ClosedPointWedge.t1Space_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t1Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t1Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t1Space_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[T₁](../properties/t1.md) if and only if both $X$ and $Y$ are T₁.

## Proof

Both summands embed into $X \vee Y$, while conversely every singleton in $X \vee Y$ is either the closed glued point or the image of a closed singleton under one of the closed inclusions.
