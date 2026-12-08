---
name: Closed-point wedges and finite dimensionality
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.finite-dimensional, ~arg2.finite-dimensional, result.finite-dimensional]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.finite-dimensional, arg1.finite-dimensional]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.finite-dimensional, arg2.finite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [finite-dimensional](../properties/finite-dimensional.md) if and only if both $X$ and $Y$ are.

## Proof

Covering dimension of the wedge is the maximum of the covering dimensions of its two closed summands. $\blacksquare$
