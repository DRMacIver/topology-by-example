---
name: "Anti-Urysohn countable powers"
kind: transfer
operator: countable-power
rule: iff-all
property: anti-urysohn
status: lean
lean: TopologyByExample.AntiUrysohnSpace.power_iff
lean_proof: "TopologyByExample.AntiUrysohnSpace.power_iff ℕ"
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[anti-Urysohn](../properties/anti-urysohn.md) if and only if $X$ is.

## Proof

Use [preservation by products](products-anti-urysohn.md) in one direction.
In the other, evaluation at zero is a
[continuous surjection](continuous-image-anti-urysohn.md), since every point has a constant sequence. $\blacksquare$
