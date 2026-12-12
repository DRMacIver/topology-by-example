---
name: Pseudocompactness of the cofinite refinement implies pseudocompactness of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.pseudocompact, arg1.pseudocompact]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectPseudocompact
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [pseudocompact](../properties/pseudocompact.md), so is $X$.

## Proof

A continuous real function on $X$ remains continuous on $R(X)$, where
it has bounded range. $\blacksquare$
