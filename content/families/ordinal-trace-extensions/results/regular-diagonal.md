---
name: 'Hitting traces rule out a regular $G_\delta$-diagonal'
order: 7
when: [hitting]
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.not_regular_diagonal
---
## Statement

If the traces are hitting, there is no sequence of open neighbourhoods
of the diagonal in $Y^2$ whose closures intersect in the diagonal.

## Proof

The space is [Hausdorff](../values/t2.md)
and [completely regular](../../../theorems/zero-dimensional-implies-completely-regular.md)
by its [clopen base](../values/zero-dimensional.md).
Hitting gives [pseudocompactness](pseudocompactness.md).
A [regular $G_\delta$-diagonal](../../../theorems/regular-diagonal-compact.md)
would then give compactness, contradicting
[noncompactness](../values/compact.md). $\blacksquare$
