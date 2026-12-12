---
name: Cofinite refinement preserves sequential discreteness
kind: transfer
operator: cofinite-refinement
clauses:
  - [~arg1.sequentially-discrete, result.sequentially-discrete]
status: lean
lean: TopologyByExample.CofiniteRefinement.sequentiallyDiscrete
---
## Statement

If $X$ is [sequentially discrete](../properties/sequentially-discrete.md), so is its [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$.

## Proof

Every sequence converging to $x$ in $R(X)$ converges to $x$ in $X$,
so it is eventually equal to $x$. $\blacksquare$
