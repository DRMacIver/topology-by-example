---
name: The countable chain condition of the cofinite refinement implies the countable chain condition of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectCcc
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md), so does $X$.

## Proof

Any family of pairwise disjoint nonempty open sets in $X$ is still such
a family in $R(X)$, so is countable. $\blacksquare$
