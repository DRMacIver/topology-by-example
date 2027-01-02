---
name: A countable power is quasi-metrizable iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: quasi-metrizable
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [quasi-metrizable](../properties/quasi-metrizable.md) if and only if $X$ is.

## Proof

Use the [countable product construction](countable-products-quasi-metrizable.md). In the other direction, restrict the distance to the subspace of constant sequences. $\blacksquare$
