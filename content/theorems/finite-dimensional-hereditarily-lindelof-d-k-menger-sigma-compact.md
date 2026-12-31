---
name: 'σ-compactness of finite-dimensional hereditarily Lindelöf $k$-Menger D-spaces that are σ-relatively compact'
kind: implication
hypotheses: [finite-dimensional, hereditarily-lindelof, sigma-relatively-compact, van-douwen-d-space, k-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.sigma_finiteDimensional_dSpace
lean_proof: "@TopologyByExample.CoverGames.CompactBounds.sigma_finiteDimensional_dSpace X t h1 h2 h3 h4 h5"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
[σ-relatively compact](../properties/sigma-relatively-compact.md)
[D-space](../properties/van-douwen-d-space.md) that is
[$k$-Menger](../properties/k-menger.md) is
[σ-compact](../properties/sigma-compact.md).

## Proof

In a finite-dimensional D-space
[each point has compact closure](finite-dimensional-compact-point-closures.md).
Thus each proper filter has a
[compact set of limits](finite-dimensional-compact-filter-limits.md)
with Lindelöf complement. Apply the
[compact bound](k-menger-compact-filter-limits.md) to each member of
a countable relatively compact cover. The resulting compact sets
cover the space. $\blacksquare$
