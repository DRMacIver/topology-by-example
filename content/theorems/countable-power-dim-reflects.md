---
name: Countable powers reflect covering dimension bounds
kind: transfer
operator: countable-power
clauses:
  - [~result.dim-at-most-one, arg1.dim-at-most-one]
  - [~result.finite-dimensional, arg1.finite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.piNat_dimAtMostOne_of_piNat
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_dimAtMostOne_of_piNat, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_finiteDimensional_of_piNat⟩"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ has [covering dimension at most one](../properties/dim-at-most-one.md) or is [finite-dimensional](../properties/finite-dimensional.md), then so is $X$.

## Proof

The diagonal embeds $X$ as a closed subspace of $X^{\mathbb{N}}$. $\blacksquare$
