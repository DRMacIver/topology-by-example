---
name: Compact neighbourhoods in pseudoradial spaces with open orbits, countable $\pi$-character and a $k$-Menger strategy
kind: implication
hypotheses: [countable-pi-character, open-orbits, pseudoradial, strategically-k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.weaklyLocallyCompact_pi_pseudoradial
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.weaklyLocallyCompact_pi_pseudoradial X t h1 h2 h3 h4"
---
## Statement

Let $X$ be a [strategically $k$-Menger](../properties/strategically-k-menger.md)
[pseudoradial](../properties/pseudoradial.md) space
with [countable $\pi$-character](../properties/countable-pi-character.md)
and [open orbits](../properties/open-orbits.md). Then $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Each point $x$ has an [open neighbourhood](open-orbits-relative-pi-character.md)
$V$ such that every open cover of $X$ has a finite subfamily covering
$V$. The [compact bound](compact-bounds-strategic-pseudoradial.md) for
$V$ gives a compact neighbourhood of $x$. $\blacksquare$
