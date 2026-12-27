---
name: 'Isolated points in the cocountable coarsening'
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~result.has-isolated-point, arg1.has-isolated-point]
status: lean
lean: TopologyByExample.CocountableAt.reflects_isolated
lean_proof: >-
  TopologyByExample.CocountableAt.reflects_isolated (p := Classical.choice)
---
## Statement

If the [cocountable coarsening](../operators/cocountable-coarsening.md)
of $X$ has an [isolated point](../properties/has-isolated-point.md),
then so does $X$.

## Proof

A singleton open in the coarsening was already open in $X$. $\blacksquare$
