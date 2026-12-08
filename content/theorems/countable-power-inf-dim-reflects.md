---
name: Countable powers reflect countable and weak infinite-dimensionality
kind: transfer
operator: countable-power
clauses:
  - [~result.countable-dimensional, arg1.countable-dimensional]
  - [~result.weakly-infinite-dimensional, arg1.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.piNat_countableDimensional_of_piNat
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_countableDimensional_of_piNat, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_weaklyInfiniteDimensional_of_piNat⟩"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ is [countable-dimensional](../properties/countable-dimensional.md) or [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md), then so is $X$.

## Proof

Both properties pass to closed subspaces, and $X$ embeds closed along the diagonal of $X^{\mathbb{N}}$. $\blacksquare$
