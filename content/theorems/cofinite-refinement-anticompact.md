---
name: Anticompactness and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.CofiniteRefinement.anticompactSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[anticompact](../properties/anticompact.md) if and only if $X$ is anticompact.

## Proof

Every compact subset is finite in one topology precisely when it is so in the other,
since the [compact subsets](cofinite-refinement-compact.md) are unchanged.
$\blacksquare$
