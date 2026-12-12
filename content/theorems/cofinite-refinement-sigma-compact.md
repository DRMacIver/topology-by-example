---
name: σ-compactness and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.CofiniteRefinement.sigmaCompactSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[σ-compact](../properties/sigma-compact.md) if and only if $X$ is σ-compact.

## Proof

The [compact subsets](cofinite-refinement-compact.md) agree in the two topologies, so
their countable unions agree as well. $\blacksquare$
