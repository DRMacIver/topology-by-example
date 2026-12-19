---
name: A compact neighbourhood in nonempty $k_1$-spaces of countable $\pi$-character with a $k$-Menger strategy
kind: implication
hypotheses: [countable-pi-character, k1-space, ~empty-space-property, strategically-k-menger]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.not_nowhere_of_kOne
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.not_nowhere_of_kOne X t h1 h2 h3 h4"
---
## Statement

Let $X$ be a nonempty [$k_1$-space](../properties/k1-space.md)
with [countable $\pi$-character](../properties/countable-pi-character.md).
Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md).
Then $X$ is not [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Take $p\in X$. It has a countable local $\pi$-base, so some point
of $X$ has a [compact neighbourhood](strategic-k-menger-local-pi-compact.md). $\blacksquare$
