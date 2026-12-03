---
name: Closed-point wedges and totally disconnected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.totally-disconnected, ~arg2.totally-disconnected, result.totally-disconnected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.totally-disconnected, arg1.totally-disconnected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.totally-disconnected, arg2.totally-disconnected]
status: lean
lean: TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[totally disconnected](../properties/totally-disconnected.md) if and only if both $X$ and $Y$ are totally disconnected.

## Proof

Both inclusions are continuous injections, so connected subsets of $X$ or $Y$ map to connected subsets of $X \vee Y$. Conversely, if $X$ and $Y$ are totally disconnected, the images of any connected subset of $X \vee Y$ under both retractions are singletons, forcing the subset itself to be a singleton.
