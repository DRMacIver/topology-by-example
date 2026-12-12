---
name: Strong connectedness of the cofinite refinement implies strong connectedness of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.strongly-connected, arg1.strongly-connected]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectStronglyConnected
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [strongly connected](../properties/strongly-connected.md), so is $X$.

## Proof

Each continuous real function on $X$ is continuous on $R(X)$ and therefore
constant. $\blacksquare$
