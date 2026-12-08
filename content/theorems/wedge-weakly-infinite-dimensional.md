---
name: Closed-point wedges and weak infinite-dimensionality
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.weakly-infinite-dimensional, ~arg2.weakly-infinite-dimensional, result.weakly-infinite-dimensional]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.weakly-infinite-dimensional, arg1.weakly-infinite-dimensional]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.weakly-infinite-dimensional, arg2.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md) if and only if both $X$ and $Y$ are.

## Proof

Separators in $X$ and $Y$ for disjoint closed pairs can be combined across the single glued point by reserving one index to avoid the glued point, and conversely the property passes to closed subspaces. $\blacksquare$
