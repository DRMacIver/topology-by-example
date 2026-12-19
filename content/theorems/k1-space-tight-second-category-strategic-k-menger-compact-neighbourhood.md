---
name: A compact neighbourhood from the $k$-Menger game in a countably tight semiregular $k_1$-space of second category
kind: implication
hypotheses: [semiregular, countable-tightness, k1-space, second-category, strategically-k-menger]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.not_nowhere_of_tight_kOne
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.not_nowhere_of_tight_kOne X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be a [semiregular](../properties/semiregular.md)
[$k_1$-space](../properties/k1-space.md) of
[countable tightness](../properties/countable-tightness.md) and
[second category](../properties/second-category.md).
If $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md),
then some point has a [compact neighbourhood](../properties/nowhere-locally-compact.md).

## Proof

The winning strategy gives
[$\sigma$-compactness](k1-strategic-k-menger-sigma-compact.md).
Consequently some point has a
[countable local $\pi$-base](sigma-compact-tight-second-category-local-pi-base.md).
Using the strategy again gives a
[compact neighbourhood somewhere in $X$](strategic-k-menger-local-pi-compact.md). $\blacksquare$
