---
name: 'From σ-relative compactness to σ-compactness in finite-dimensional $k$-Menger spaces'
kind: implication
hypotheses: [compact-point-closures, finite-dimensional, hereditarily-lindelof, k-menger, sigma-relatively-compact]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.finiteDimensional_hereditarilyLindelof
lean_proof: >-
  (TopologyByExample.CoverGames.CompactBounds.finiteDimensional_hereditarilyLindelof h4 h1).sigma
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and [$k$-Menger](../properties/k-menger.md) with
[compact point closures](../properties/compact-point-closures.md).
If $X$ is [σ-relatively compact](../properties/sigma-relatively-compact.md),
then $X$ is [σ-compact](../properties/sigma-compact.md).

## Proof

Each proper filter has a
[compact set of limits](finite-dimensional-compact-filter-limits.md)
whose complement is Lindelöf. Hence every member of a countable
relatively compact cover [lies in a compact set](k-menger-compact-filter-limits.md).
These compact sets cover $X$. $\blacksquare$
