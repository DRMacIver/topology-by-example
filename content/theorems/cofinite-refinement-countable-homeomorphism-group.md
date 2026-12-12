---
name: Countability of the homeomorphism group of a cofinite refinement
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.countable-homeomorphism-group, arg1.countable-homeomorphism-group]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectCountableHomeomorphismGroup
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ has a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md), then
so does $X$.

## Proof

The original homeomorphisms form a subgroup of the countable homeomorphism group of
the refinement. $\blacksquare$
