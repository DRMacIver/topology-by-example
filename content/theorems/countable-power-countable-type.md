---
name: A countable power is of countable type iff its base is
kind: transfer
operator: countable-power
rule: iff-all
property: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is [of countable type](../properties/countable-type.md) if and only if $X$ is of countable type.

## Proof

*From the base to the power.* Apply the
[countable product theorem](countable-type-countable-products.md).

*From the power to the base.* A coordinate projection is continuous
and open and has the continuous section taking a point to the corresponding
constant sequence. Thus every compact set is the projection of a compact set.
Apply the [open map theorem](countable-type-open-images.md). $\blacksquare$
