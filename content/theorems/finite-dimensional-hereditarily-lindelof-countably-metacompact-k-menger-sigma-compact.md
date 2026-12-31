---
name: 'σ-compactness of finite-dimensional hereditarily Lindelöf countably metacompact $k$-Menger spaces that are σ-relatively compact'
kind: implication
hypotheses: [finite-dimensional, hereditarily-lindelof, sigma-relatively-compact, countably-metacompact, k-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.sigma_finiteDimensional_countablyMetacompact
lean_proof: "@TopologyByExample.CoverGames.CompactBounds.sigma_finiteDimensional_countablyMetacompact X t h1 h2 h3 h4 h5"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
[σ-relatively compact](../properties/sigma-relatively-compact.md),
[countably metacompact](../properties/countably-metacompact.md)
[$k$-Menger](../properties/k-menger.md) space is
[σ-compact](../properties/sigma-compact.md).

## Proof

Each point $x$ has compact closure. Given a cover of
$\overline{\{x\}}$ by open sets of $X$, take a countable subcover
and add the complement of the closure. In a point-finite open
refinement, each member meeting the closure contains $x$.
Only finitely many do so, giving a finite subcover of the closure.

Thus each proper filter has a
[compact set of limits](finite-dimensional-compact-filter-limits.md),
and the complement is Lindelöf. Apply the
[compact bound](k-menger-compact-filter-limits.md) to each member
of a countable relatively compact cover. The resulting compact
sets cover the space. $\blacksquare$
