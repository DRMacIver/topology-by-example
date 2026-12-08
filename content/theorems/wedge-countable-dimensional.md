---
name: Closed-point wedges and countable dimensionality
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.countable-dimensional, ~arg2.countable-dimensional, result.countable-dimensional]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countable-dimensional, arg1.countable-dimensional]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countable-dimensional, arg2.countable-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_countableDimensional_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_countableDimensional_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_countableDimensional_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_countableDimensional_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [countable-dimensional](../properties/countable-dimensional.md) if and only if both $X$ and $Y$ are.

## Proof

A countable union of zero-dimensional covers of $X$ and $Y$ covers $X \vee Y$, and conversely countable dimensionality passes to closed subspaces. $\blacksquare$
