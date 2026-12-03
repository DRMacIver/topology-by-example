---
name: Closed-point wedges and completely metrizable
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.completely-metrizable, ~arg2.completely-metrizable, result.completely-metrizable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.completely-metrizable, arg1.completely-metrizable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.completely-metrizable, arg2.completely-metrizable]
status: lean
lean: TopologyByExample.ClosedPointWedge.isCompletelyMetrizableSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.isCompletelyMetrizableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.isCompletelyMetrizableSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[completely metrizable](../properties/completely-metrizable.md) if and only if both $X$ and $Y$ are completely metrizable.

## Proof

Both summands sit as closed subspaces of $X \vee Y$. Conversely, when both summands are completely metrizable, $X \vee Y$ is metrizable and is the union of two closed completely metrizable subspaces, hence completely metrizable.
