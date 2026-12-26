---
name: 'The countable chain condition for powers of cones'
status: lean
lean: TopologyByExample.OrbitRepetition.fan_powerCCC
order: 24
---
## Statement

The product $F_J^{\mathbb N}$ satisfies the countable chain condition.

## Proof

It is a continuous image of
$\{0,1\}^{\mathbb N\times J}\times[0,1]^{\mathbb N}$ by forming
a cone point from the $n$th row of bits and the $n$th height.
The source is a [product of separable spaces](../../../theorems/products-separable-spaces-countable-chain-condition.md).
A disjoint family of nonempty open sets pulls back to such a family
of the same size. $\blacksquare$
