---
name: A countable power is convergently strongly Choquet iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) if and only if $X$ is.

## Proof

Apply the [countable product theorem](countable-products-convergently-strongly-choquet.md). Conversely, evaluation at zero is a [continuous open surjection](convergent-choquet-open-images.md). $\blacksquare$
