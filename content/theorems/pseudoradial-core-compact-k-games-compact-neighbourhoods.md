---
name: Compact neighbourhoods in core compact pseudoradial spaces with $k$-cover selections
kind: implication
hypotheses: [pseudoradial, core-compact, strategically-k-menger, k-rothberger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.core_of_pseudoradial
---
## Statement

Let $X$ be a [pseudoradial space](../properties/pseudoradial.md) that is both
[strategically $k$-Menger](../properties/strategically-k-menger.md) and
[$k$-Rothberger](../properties/k-rothberger.md).
If $X$ is [core compact](../properties/core-compact.md), it is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Each point has an open neighbourhood way below $X$. By the
[compact bound theorem for pseudoradial spaces](compact-bounds-pseudoradial.md),
this neighbourhood lies in a compact set, which is itself a
neighbourhood of the point. $\blacksquare$
