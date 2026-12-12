---
name: Connectedness of the cofinite refinement implies connectedness of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.connected, arg1.connected]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectConnected
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [connected](../properties/connected.md), so is $X$.

## Proof

A separation in $X$ would still be a separation in $R(X)$. $\blacksquare$
