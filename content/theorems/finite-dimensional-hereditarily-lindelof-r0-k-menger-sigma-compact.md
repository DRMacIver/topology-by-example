---
name: 'σ-compactness of finite-dimensional hereditarily Lindelöf $k$-Menger $R_0$ spaces that are σ-relatively compact'
kind: implication
hypotheses: [finite-dimensional, hereditarily-lindelof, sigma-relatively-compact, r0, k-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.sigma_finiteDimensional_r0
lean_proof: "@TopologyByExample.CoverGames.CompactBounds.sigma_finiteDimensional_r0 X t h1 h2 h3 h4 h5"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
[σ-relatively compact](../properties/sigma-relatively-compact.md)
[R₀](../properties/r0.md) [$k$-Menger](../properties/k-menger.md)
space is [σ-compact](../properties/sigma-compact.md).

## Proof

Each point has compact closure, since the points of the closure
have the same neighbourhoods. Thus each proper filter has a
[compact set of limits](finite-dimensional-compact-filter-limits.md)
with Lindelöf complement. Apply the
[compact bound](k-menger-compact-filter-limits.md) to each member of
a countable relatively compact cover. The resulting compact sets
cover the space. $\blacksquare$
