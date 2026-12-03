---
name: Closed-point wedges and perfectly normal
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.perfectly-normal, ~arg2.perfectly-normal, result.perfectly-normal]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.perfectly-normal, arg1.perfectly-normal]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.perfectly-normal, arg2.perfectly-normal]
status: lean
lean: TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[perfectly normal](../properties/perfectly-normal.md) if and only if both $X$ and $Y$ are perfectly normal.

## Proof

Both summands embed into $X \vee Y$. Conversely, $X \vee Y$ is normal and every closed set $F$ has closed preimages in $X$ and $Y$ expressible as countable intersections of open sets; taking their unions (or removing the closed basepoints when the glued point lies outside $F$) exhibits $F$ as a $G_\delta$ set.
