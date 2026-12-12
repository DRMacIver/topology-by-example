---
name: Noetherian spaces and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.CofiniteRefinement.noetherianSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[Noetherian](../properties/noetherian.md) if and only if $X$ is Noetherian.

## Proof

A space is Noetherian exactly when every subset is compact. Apply the equivalence for
[compact subsets](cofinite-refinement-compact.md). $\blacksquare$
