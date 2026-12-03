---
name: Closed-point wedges and strongly connected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.strongly-connected, ~arg2.strongly-connected, result.strongly-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.strongly-connected, arg1.strongly-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.strongly-connected, arg2.strongly-connected]
status: lean
lean: TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[strongly connected](../properties/strongly-connected.md) if and only if both $X$ and $Y$ are strongly connected.

## Proof

Composing a continuous real function on $X$ or $Y$ with the corresponding retraction gives a continuous real function on $X \vee Y$. Conversely, a continuous real function on $X \vee Y$ is constant on both summands and agrees at the glued point, hence is globally constant.
