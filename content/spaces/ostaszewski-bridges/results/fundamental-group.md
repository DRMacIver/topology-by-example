---
name: Free fundamental group of rank $\aleph_1$
status: lean
lean: TopologyByExample.HalfLineBridges.Example.calculation
---
## Statement

At each basepoint the [fundamental group](../../../glossary/fundamental-group.md)
is free of rank $\aleph_1$. First integral
[homology](../../../glossary/singular-homology.md) is free abelian of
rank $\aleph_1$. The space is [aspherical](../../../properties/aspherical.md),
and its singular homology groups in degrees at least two vanish with
coefficients in any commutative ring.

## Proof

The [centres](centres.md) form a copy of
[Ostaszewski’s space](../../ostaszewski-space/index.md).
It is [Hausdorff](../../ostaszewski-space/t2.md) and
[has cardinality $\aleph_1$](../../ostaszewski-space/results/cardinality.md).
Apply the [group calculation for the two-circle construction](../../../theorems/two-circle-fundamental-group.md)
with the intervals placed as in the [definition](../index.md). $\blacksquare$
