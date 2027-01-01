---
name: A countable power is quasi-Polish iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: quasi-polish
status: lean
lean: TopologyByExample.QuasiPolishSpace.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [quasi-Polish](../properties/quasi-polish.md) if and only if $X$ is.

## Proof

Use [complete quasi-metrizability of countable powers](countable-power-completely-quasi-metrizable.md). A countable base gives a countable base of cylinders with finitely many restrictions. Conversely, the constant sequences form a copy of the space and inherit second countability. $\blacksquare$
