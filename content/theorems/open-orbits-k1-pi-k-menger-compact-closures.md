---
name: Compact closures from the $k$-Menger game on $k_1$-spaces
kind: implication
hypotheses: [countable-pi-character, open-orbits, k1-space, countably-paracompact, strategically-k-menger]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.locallyRelative_pi_kOne
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) with
[countable $\pi$-character](../properties/countable-pi-character.md)
and [open orbits](../properties/open-orbits.md).
Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and [countably paracompact](../properties/countably-paracompact.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

By the [open orbit argument](open-orbits-relative-pi-character.md),
every point has an open neighbourhood $V$ such that every open cover
of $X$ has a finite subfamily covering $V$.

The winning strategy implies the Menger property and hence the
Lindelöf property. Together with countable paracompactness this gives
paracompactness. The [locally finite refinement argument](paracompact-sigma-relatively-compact-implies-sigma-compact.md)
now shows that $\overline V$ is compact. $\blacksquare$
