---
name: A small diagonal excludes strong collectionwise normality
status: lean
lean: TopologyByExample.HalfLineBridges.Example.original_diagonal
---
## Statement

The space $O$ cannot have both a
[small diagonal](../../../properties/small-diagonal.md) and
[strong collectionwise normality](../../../properties/strongly-collectionwise-normal.md).

## Proof

Two uncountable closed sets have
[countable complements](closed.md), so they intersect. Since $O$ is
[uncountable](cardinality.md) and [Hausdorff](../t2.md), the
[obstruction for spaces where large closed sets meet](../../../theorems/intersecting-closed-sets-small-strong.md)
applies. $\blacksquare$
