---
name: Covering dimension two
status: lean
lean: TopologyByExample.HalfLineBridges.Example.dimension
---
## Statement

Ostaszewski’s space with two circles has
[covering dimension](../../../properties/dim-at-most-one.md) exactly two.

## Proof

The two poles and a nonisolated centre show that the covering dimension
is [not at most one](../dim-at-most-one.md).

For the upper bound, [Ostaszewski’s space](../../ostaszewski-space/index.md)
$O$ is [ultranormal](../../ostaszewski-space/ultranormal.md). Hence $O$ has
[covering dimension at most zero](../../../theorems/ultranormal-iff-covering-dimension-zero.md).
It is also [Hausdorff](../../ostaszewski-space/t2.md), hence $T_1$. The
[upper bound for the two-circle construction](../../../theorems/two-circle-dimension-bound.md)
now gives covering dimension at most two. $\blacksquare$

The space is nevertheless [locally 1-Euclidean](../locally-one-euclidean.md),
so every point has an open neighbourhood homeomorphic to an open interval.
