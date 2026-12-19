---
name: Compact neighbourhoods in $k_1$-spaces with open orbits, countable $\pi$-character and a $k$-Menger strategy
kind: implication
hypotheses: [countable-pi-character, open-orbits, k1-space, strategically-k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.weaklyLocallyCompact_pi_kOne
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.weaklyLocallyCompact_pi_kOne X t h1 h2 h3 h4"
---
## Statement

Let $X$ be a [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_1$-space](../properties/k1-space.md)
with [countable $\pi$-character](../properties/countable-pi-character.md)
and [open orbits](../properties/open-orbits.md). Then $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Each point $x$ has an [open neighbourhood](open-orbits-relative-pi-character.md)
$V$ such that every open cover of $X$ has a finite subfamily covering
$V$. The [compact bound](compact-bounds-strategic-k1.md) for
$V$ gives a compact neighbourhood of $x$. $\blacksquare$
