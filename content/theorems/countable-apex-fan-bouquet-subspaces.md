---
name: Subspace obstructions in countable-apex fan bouquets
kind: transfer
operator: countable-apex-fan-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.has-dispersion-point]
  - [~result.frechet-urysohn]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.CountableFanTree.plainProfile
lean_proof: "TopologyByExample.CountableFanTree.plainProfile X"
---
## Statement

For nonempty $X$ the [countable-apex fan bouquet](../operators/countable-apex-fan-bouquet.md)
has no dispersion point, fails to be Fréchet–Urysohn and contains a
nontrivial convergent sequence.

## Proof

Each [tree](../spaces/countable-apex-fan-tree/index.md) embeds into the
bouquet. Given any point, a nontrivial connected subset of that copy
[avoids the point](../spaces/countable-apex-fan-tree/has-dispersion-point.md).
The Fréchet–Urysohn property would pass to the copy, contradicting
[the two levels of feet](../spaces/countable-apex-fan-tree/frechet-urysohn.md).
The first level already gives a nontrivial convergent sequence. $\blacksquare$
