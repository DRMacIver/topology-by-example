---
name: Separability of the cofinite refinement implies separability of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.separable, arg1.separable]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectSeparable
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [separable](../properties/separable.md), so is $X$.

## Proof

A countable dense set in $R(X)$ meets every nonempty open set in $X$. $\blacksquare$
