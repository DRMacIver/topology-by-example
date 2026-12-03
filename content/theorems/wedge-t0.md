---
name: Closed-point wedges and T₀
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t0, ~arg2.t0, result.t0]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.t0, arg1.t0]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.t0, arg2.t0]
status: lean
lean: TopologyByExample.ClosedPointWedge.t0Space_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t0Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t0Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t0Space_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[T₀](../properties/t0.md) if and only if both $X$ and $Y$ are T₀.

## Proof

Both summands embed into $X \vee Y$, while in the converse direction the continuous retractions onto $X$ and $Y$ separate any two distinct points of $X \vee Y$ in at least one summand.
