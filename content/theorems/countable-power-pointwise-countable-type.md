---
name: A countable power is of pointwise countable type iff its base is
kind: transfer
operator: countable-power
rule: iff-all
property: pointwise-countable-type
status: lean
lean: TopologyByExample.PointwiseCountableType.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is [of pointwise countable type](../properties/pointwise-countable-type.md) if and only if $X$ is of pointwise countable type.

## Proof

*From the base to the power.* Apply the
[countable product theorem](pointwise-countable-type-countable-products.md).

*From the power to the base.* A coordinate projection is continuous
and open and has the continuous section taking a point to the corresponding
constant sequence.
Apply the [open map theorem](pointwise-countable-type-open-images.md). $\blacksquare$
