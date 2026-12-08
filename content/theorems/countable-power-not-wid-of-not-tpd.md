---
name: Countable powers of non-totally-path-disconnected Hausdorff spaces are strongly infinite-dimensional
kind: transfer
operator: countable-power
clauses:
  - [~arg1.t2, arg1.totally-path-disconnected, ~result.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected
lean_proof: "fun ht2 h ↦ by let := ht2; exact Classical.byContradiction fun hntpd ↦ TopologyByExample.PolishSpaces.piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected hntpd h"
---
## Statement

If $X$ is a [Hausdorff](../properties/t2.md) space that is not [totally path-disconnected](../properties/totally-path-disconnected.md), then its [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ is not [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

A nonconstant path in a Hausdorff space contains a closed copy of $[0, 1]$, so $X^{\mathbb{N}}$ contains a closed copy of the Hilbert cube $[0, 1]^{\mathbb{N}}$. $\blacksquare$
