---
name: Cofinite refinement preserves isolated points
kind: transfer
operator: cofinite-refinement
clauses:
  - [~arg1.has-isolated-point, result.has-isolated-point]
status: lean
lean: TopologyByExample.CofiniteRefinement.isolated
---
## Statement

If $X$ has an [isolated point](../properties/has-isolated-point.md), so does its [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$.

## Proof

Every open singleton remains open in the refinement. $\blacksquare$
