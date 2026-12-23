---
name: σ-compactness in Hausdorff $k$-Menger spaces with $G_\delta$ points
kind: implication
hypotheses: [t2, sigma-relatively-compact, k-menger, gdelta-points]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ParameterizedHL.sigma_of_gdelta_points
lean_proof: "@TopologyByExample.ParameterizedHL.sigma_of_gdelta_points X t h1 h2 h3 h4"
---
## Statement

Every Hausdorff [σ-relatively compact](../properties/sigma-relatively-compact.md)
[$k$-Menger](../properties/k-menger.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[σ-compact](../properties/sigma-compact.md).

## Proof

Take a countable cover by sets $B_n$ such that every open cover of the
space has a finite subfamily covering $B_n$ for each $n$.
The singletons form a cover by compact $G_\delta$ sets, so each $B_n$
has a [compact bound](compact-bounds-gdelta-cover.md).
These bounds form a countable compact cover. $\blacksquare$
