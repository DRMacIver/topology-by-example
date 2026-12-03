---
name: Closed-point wedges and zero-dimensional
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.zero-dimensional, ~arg2.zero-dimensional, result.zero-dimensional]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.zero-dimensional, arg1.zero-dimensional]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.zero-dimensional, arg2.zero-dimensional]
status: lean
lean: TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[zero-dimensional](../properties/zero-dimensional.md) if and only if both $X$ and $Y$ are zero-dimensional.

## Proof

Both summands embed into $X \vee Y$. Conversely, unions of clopen neighbourhoods of $x_0$ and $y_0$ form a clopen neighbourhood base at the glued point, while clopen subsets avoiding the closed basepoints form a clopen neighbourhood base at all other points.
