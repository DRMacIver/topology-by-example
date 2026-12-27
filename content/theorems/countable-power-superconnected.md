---
name: "Superconnected countable powers"
kind: transfer
operator: countable-power
rule: iff-all
property: superconnected
status: lean
lean: TopologyByExample.SuperconnectedSpace.power_iff
lean_proof: "TopologyByExample.SuperconnectedSpace.power_iff ℕ"
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[superconnected](../properties/superconnected.md) if and only if $X$ is.

## Proof

Use [preservation by products](products-superconnected.md) in one direction.
In the other, evaluation at zero is a
[continuous surjection](continuous-image-superconnected.md), since every point has a constant sequence. $\blacksquare$
