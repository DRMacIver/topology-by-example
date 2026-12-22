---
name: Compact neighbourhoods in core compact $k_1$-spaces with $k$-cover selections
kind: implication
hypotheses: [k1-space, core-compact, strategically-k-menger, k-rothberger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.core_of_kOne
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) that is both
[strategically $k$-Menger](../properties/strategically-k-menger.md) and
[$k$-Rothberger](../properties/k-rothberger.md).
If $X$ is [core compact](../properties/core-compact.md), it is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Each point has an open neighbourhood way below $X$. By the
[compact bound theorem for $k_1$-spaces](compact-bounds-k1.md),
this neighbourhood lies in a compact set, which is itself a
neighbourhood of the point. $\blacksquare$
