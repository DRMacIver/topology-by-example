---
name: 'σ-compactness of finite-dimensional σ-relatively compact $k$-Menger spaces with $G_\delta$ points'
kind: implication
hypotheses: [finite-dimensional, sigma-relatively-compact, k-menger, gdelta-points]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.sigma_finiteDimensional_gdelta
lean_proof: "@TopologyByExample.CoverGames.CompactBounds.sigma_finiteDimensional_gdelta X t h1 h2 h3 h4"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md),
[σ-relatively compact](../properties/sigma-relatively-compact.md)
[$k$-Menger](../properties/k-menger.md) space with
[$G_\delta$ points](../properties/gdelta-points.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

The space is [T₁](gdelta-points-implies-t1.md), so the
[disjoint closure argument](finite-dimensional-compact-filter-limits.md)
bounds the number of limits of any proper filter by $\dim X+1$.
The set of limits is a finite $G_\delta$ set.
Its complement is a countable union of closed sets in a
[Lindelöf](k-lindelof-implies-lindelof.md) space and hence Lindelöf.
Apply the [compact bound](k-menger-compact-filter-limits.md) to each
member of a countable relatively compact cover. The resulting compact
sets cover the space. $\blacksquare$
