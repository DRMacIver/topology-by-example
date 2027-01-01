---
name: A countable power is completely quasi-metrizable iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: completely-quasi-metrizable
status: lean
lean: TopologyByExample.CompletelyQuasiMetrizableSpace.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [completely quasi-metrizable](../properties/completely-quasi-metrizable.md) if and only if $X$ is.

## Proof

Apply the [countable product theorem](countable-products-completely-quasi-metrizable.md). Conversely, for nonempty $X$ split off the first coordinate and apply [product reflection](product-completely-quasi-metrizable.md). If $X$ is empty its power is also empty. $\blacksquare$
