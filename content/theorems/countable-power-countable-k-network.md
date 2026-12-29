---
name: 'Countable powers preserve countable $k$-networks'
kind: transfer
operator: countable-power
rule: all-implies
property: countable-k-network
status: lean
lean: TopologyByExample.CountableKNetwork.countablePower
---
## Statement

If $X$ has a [countable $k$-network](../properties/countable-k-network.md),
then so does its [countable power](../operators/countable-power.md)
$X^{\mathbb N}$.

## Proof

Apply the [countable product theorem](countable-product-countable-k-networks.md)
with each factor equal to $X$. $\blacksquare$
