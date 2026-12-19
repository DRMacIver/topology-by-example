---
name: Relative covers from the $k$-Menger game on $k_1$-spaces
kind: implication
hypotheses: [countable-pi-character, open-orbits, k1-space, strategically-k-menger]
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.sigmaRelative_pi_kOne
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) with
[countable $\pi$-character](../properties/countable-pi-character.md)
and [open orbits](../properties/open-orbits.md).
Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md).
Then $X$ is [σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

By the [open orbit argument](open-orbits-relative-pi-character.md),
every point has an open neighbourhood $V$ such that every open cover
of $X$ has a finite subfamily covering $V$.

The winning strategy implies the Menger property and hence the
Lindelöf property. Take a countable subcover by these neighbourhoods.
It witnesses σ-relative compactness. $\blacksquare$
