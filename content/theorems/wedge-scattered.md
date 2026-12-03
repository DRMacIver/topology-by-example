---
name: Closed-point wedges and scattered
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.scattered, ~arg2.scattered, result.scattered]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.scattered, arg1.scattered]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.scattered, arg2.scattered]
status: lean
lean: TopologyByExample.ClosedPointWedge.scatteredSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.scatteredSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.scatteredSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.scatteredSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[scattered](../properties/scattered.md) if and only if both $X$ and $Y$ are scattered.

## Proof

Both inclusions are continuous injections into $X \vee Y$. Conversely, any nonempty subset $S \subseteq X \vee Y$ that meets the open set $X \setminus \{x_0\}$ or $Y \setminus \{y_0\}$ inherits a point isolated in $S$ from the scattered summand, and otherwise $S$ consists solely of the glued point, which is isolated in $S$.
