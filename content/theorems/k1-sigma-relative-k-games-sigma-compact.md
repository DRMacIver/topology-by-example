---
name: Countable compact covers of $k_1$-spaces with $k$-cover selections
kind: implication
hypotheses: [k1-space, sigma-relatively-compact, strategically-k-menger, k-rothberger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.sigma_of_kOne
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) that is both
[strategically $k$-Menger](../properties/strategically-k-menger.md) and
[$k$-Rothberger](../properties/k-rothberger.md).
If $X$ is [σ-relatively compact](../properties/sigma-relatively-compact.md),
it is [σ-compact](../properties/sigma-compact.md).

## Proof

Write $X$ as a countable union of relatively compact sets.
The [compact bound theorem for $k_1$-spaces](compact-bounds-k1.md)
enlarges each of these to a compact set. The enlarged sets still cover $X$. $\blacksquare$
