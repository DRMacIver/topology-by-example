---
name: Closed-point wedges and countably metacompact
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.countably-metacompact, ~arg2.countably-metacompact, result.countably-metacompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countably-metacompact, arg2.countably-metacompact]
status: lean
lean: TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[countably metacompact](../properties/countably-metacompact.md) if and only if both $X$ and $Y$ are countably metacompact.

## Proof

Both summands sit as closed subspaces of $X \vee Y$. Conversely, $X \vee Y$ is the union of two closed countably metacompact subspaces, hence countably metacompact.
