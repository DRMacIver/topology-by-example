---
name: If a countable power is fully normal, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.fully-normal, arg1.fully-normal]
status: lean
lean: TopologyByExample.CorePowerTransfers.fullyNormal_of_pi_nat
---
## Statement

If $X^{\mathbb{N}}$ is [fully normal](../properties/fully-normal.md), then $X$ is fully normal.

## Proof

A space is fully normal if it is both [fully T₄](../properties/fully-t4.md) and [T₁](../properties/t1.md). Both properties pass from $X^{\mathbb{N}}$ to $X$, by the theorems that [if a countable power is fully T₄, so is the space](countable-power-fully-t4.md) and [a countable power is T₁ iff the space is](countable-power-t1.md). $\blacksquare$
