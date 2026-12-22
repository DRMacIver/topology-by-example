---
name: Lower bound for the power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-power-blowup
clauses:
  - [~result.cardinality-less-than-2-to-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.SinglePointPowerBlowUp.lower_bound
---
## Statement

If $X$ is nonempty, its
[power-continuum single-point indiscrete blow-up](../operators/single-point-power-blowup.md)
has cardinality [at least $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).

## Proof

The added copies of the chosen point alone form a set of size
$2^{\mathfrak c}$. $\blacksquare$
