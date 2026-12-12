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

The diagonal map embeds $X$ into its countable power, and countable
dimension passes to all subspaces. For weak infinite-dimensionality,
pull the sequence of disjoint closed pairs back along the zeroth
projection. Take separating partitions with empty total intersection
in the power, then take inverse images of the partitions and their
separating open sets along the diagonal. Since the zeroth projection
undoes the diagonal map, the resulting partitions separate the original
pairs and still have empty total intersection. $\blacksquare$
