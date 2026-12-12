---
name: Cofinite refinement preserves scatteredness
kind: transfer
operator: cofinite-refinement
clauses:
  - [~arg1.scattered, result.scattered]
status: lean
lean: TopologyByExample.CofiniteRefinement.scattered
---
## Statement

If $X$ is [scattered](../properties/scattered.md), so is its [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$.

## Proof

In every nonempty subset an isolated point for the original subspace
topology stays isolated, since the open set isolating it remains open. $\blacksquare$
