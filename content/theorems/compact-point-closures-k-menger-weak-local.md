---
name: 'Compact neighbourhoods in finite-dimensional core-compact $k$-Menger spaces'
kind: implication
hypotheses: [compact-point-closures, finite-dimensional, hereditarily-lindelof, k-menger, core-compact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.finiteDimensional_hereditarilyLindelof
lean_proof: >-
  (TopologyByExample.CoverGames.CompactBounds.finiteDimensional_hereditarilyLindelof h4 h1).localCompact
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and [$k$-Menger](../properties/k-menger.md) with
[compact point closures](../properties/compact-point-closures.md).
If $X$ is [core-compact](../properties/core-compact.md),
then $X$ is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

For each $x\in X$, choose an open neighbourhood $U$ way below $X$.
Every open cover of $X$ has a finite subfamily covering $U$.
The set of limits of each proper filter is
[compact](finite-dimensional-compact-filter-limits.md) and its complement
is Lindelöf. The [compact bound](k-menger-compact-filter-limits.md)
therefore puts $U$ inside a compact set, giving a compact
neighbourhood of $x$. $\blacksquare$
