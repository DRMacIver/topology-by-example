---
name: Hyperconnectedness of the cofinite refinement implies hyperconnectedness of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.hyperconnected, arg1.hyperconnected]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectHyperconnected
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [hyperconnected](../properties/hyperconnected.md), so is $X$.

## Proof

Disjoint nonempty open sets in $X$ remain disjoint, nonempty and open in $R(X)$. $\blacksquare$
