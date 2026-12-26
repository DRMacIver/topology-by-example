---
name: "Countable networks in countable powers"
kind: transfer
operator: countable-power
rule: iff-all
property: countable-network
status: lean
lean: TopologyByExample.CountableNetwork.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ has a
[countable network](../properties/countable-network.md) if and only if $X$ does.

## Proof

A countable network gives one on the power by the
[countable product theorem](countable-network-product.md). Conversely,
intersect a countable network on the power with the subspace of constant
sequences, which is homeomorphic to $X$. $\blacksquare$
