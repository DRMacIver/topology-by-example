---
name: Closed-point wedges and completely normal
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.completely-normal, ~arg2.completely-normal, result.completely-normal]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.completely-normal, arg1.completely-normal]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.completely-normal, arg2.completely-normal]
status: lean
lean: TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[completely normal](../properties/completely-normal.md) if and only if both $X$ and $Y$ are completely normal.

## Proof

Both summands embed into $X \vee Y$. Conversely, separated subsets $A, B$ of $X \vee Y$ restrict to separated subsets of $X$ and $Y$ because both summands are closed; separating neighbourhoods in $X$ and $Y$ either glue across the basepoint (when one set contains it) or are trimmed by removing the closed basepoints (when neither does).
