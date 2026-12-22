---
name: Lower bound for the power-continuum indiscrete product
kind: transfer
operator: indiscrete-power-prod
clauses:
  - [~result.cardinality-less-than-2-to-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.IndiscretePowerProd.lower_bound
---
## Statement

If $X$ is nonempty, its
[power-continuum indiscrete product](../operators/indiscrete-power-prod.md)
has cardinality [at least $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).

## Proof

Above any point of $X$ lies a copy of the entire second factor. $\blacksquare$
