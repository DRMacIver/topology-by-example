---
name: The square fails normality
status: lean
lean: TopologyByExample.ChartDiagonal.not_normal_square
order: 4
---
## Statement

The square $X\times X$ is not [normal](../../../properties/normal.md).

## Proof

The space is [Hausdorff](../t2.md) with a
[$G_\delta$-diagonal](../gdelta-diagonal.md).
If the square were normal, the diagonal would be
[a regular $G_\delta$](../../../theorems/normal-square-regular-gdelta-diagonal.md).
For any diagonal neighbourhood the closure of a section lies
inside the corresponding section of the closure. Thus a countable
family witnessing regularity would isolate every point by closures
of its sections, contradicting the [section obstruction](sections.md). $\blacksquare$
