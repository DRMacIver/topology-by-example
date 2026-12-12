---
name: Hereditary separability of the cofinite refinement implies hereditary separability of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.hereditarily-separable, arg1.hereditarily-separable]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectHereditarilySeparable
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [hereditarily separable](../properties/hereditarily-separable.md), so is $X$.

## Proof

In each subset take a countable set dense for the refined subspace
topology. It still meets every nonempty relatively open set for the
original topology. $\blacksquare$
