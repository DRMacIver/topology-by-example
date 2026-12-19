---
name: Compact neighbourhoods from $k$-covers on open orbits in $k_1$-spaces
kind: implication
hypotheses: [countable-pi-character, open-orbits, k1-space, strategically-k-menger, k-rothberger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.weaklyLocallyCompact_pi_kOne
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) with
[countable $\pi$-character](../properties/countable-pi-character.md)
and [open orbits](../properties/open-orbits.md).
Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and [$k$-Rothberger](../properties/k-rothberger.md).
Then $X$ is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

By the [open orbit argument](open-orbits-relative-pi-character.md),
every point has an open neighbourhood $V$ such that every open cover
of $X$ has a finite subfamily covering $V$.
By the [compact bound for $k$-covers](compact-bounds-k1.md),
$V$ lies in a compact set, which is therefore a compact neighbourhood
of the given point. $\blacksquare$
