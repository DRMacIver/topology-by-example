---
name: Closed-point wedges and metrizable
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.metrizable, ~arg2.metrizable, result.metrizable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.metrizable, arg1.metrizable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.metrizable, arg2.metrizable]
status: lean
lean: TopologyByExample.ClosedPointWedge.metrizableSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[metrizable](../properties/metrizable.md) if and only if both $X$ and $Y$ are metrizable.

## Proof

Both summands embed into $X \vee Y$. Conversely, given compatible metrics $d_X$ on $X$ and $d_Y$ on $Y$, setting $d(x, y) = d_X(x, x_0) + d_Y(y_0, y)$ across the two summands defines a metric on $X \vee Y$ inducing the wedge topology.
