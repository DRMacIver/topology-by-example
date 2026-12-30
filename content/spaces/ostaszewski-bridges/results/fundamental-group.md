---
name: Free fundamental group of rank $\aleph_1$
status: lean
lean: TopologyByExample.HalfLineBridges.Example.calculation
---
## Statement

At each basepoint the fundamental group is free of rank $\aleph_1$.
First integral homology is free abelian of rank $\aleph_1$.
All higher homotopy groups and all higher singular homology groups
with coefficients in any commutative ring vanish.

## Proof

The [centres](centres.md) form a copy of
[Ostaszewski’s space](../../ostaszewski-space/index.md).
It is [Hausdorff](../../ostaszewski-space/t2.md) and consists of
$\aleph_1$ countably infinite levels, so has cardinality $\aleph_1$.
Apply the [group calculation for the two-circle construction](../../../theorems/two-circle-fundamental-group.md)
with the intervals placed by the stated translates. $\blacksquare$
