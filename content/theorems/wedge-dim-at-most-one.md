---
name: Closed-point wedges and covering dimension at most one
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.dim-at-most-one, ~arg2.dim-at-most-one, result.dim-at-most-one]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.dim-at-most-one, arg1.dim-at-most-one]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.dim-at-most-one, arg2.dim-at-most-one]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_dimAtMostOne_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_dimAtMostOne_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_dimAtMostOne_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_dimAtMostOne_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ has [covering dimension at most one](../properties/dim-at-most-one.md) if and only if both $X$ and $Y$ do.

## Proof

The wedge is a union of two closed embeddings of $X$ and $Y$ meeting at a single closed point, so finite open covers refine simultaneously across the glued point with order at most one. $\blacksquare$
