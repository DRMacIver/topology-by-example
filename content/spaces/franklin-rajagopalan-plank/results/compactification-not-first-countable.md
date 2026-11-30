---
name: The one-point compactification of the Franklin–Rajagopalan space is not first countable
status: lean
lean: TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint
order: 1
---
## Statement

The one-point compactification $X^*$ of the Franklin–Rajagopalan space is not first
countable.

## Proof

Suppose it is. The space $X$ is T₁, being
[Hausdorff](../../franklin-rajagopalan-space/t2.md), so by the theorem that
[a T₁ space is σ-compact if the new point of its one-point compactification has a countable neighbourhood base](../../../theorems/one-point-compactification-sigma-compact-criterion.md),
$X$ would be σ-compact, and hence Lindelöf, since
[σ-compact spaces are Lindelöf](../../../theorems/sigma-compact-implies-lindelof.md).
But $X$ is [sequentially compact](../../franklin-rajagopalan-space/sequentially-compact.md),
hence countably compact, and [not compact](../../franklin-rajagopalan-space/compact.md),
and [countably compact Lindelöf spaces are compact](../../../theorems/lindelof-countably-compact-implies-compact.md).
$\blacksquare$

The space $X^*$ is compact and Hausdorff, and it is sequentially compact, since
[the one-point compactification of a sequentially compact space is sequentially compact](../../../theorems/one-point-compactification-sequentially-compact.md).
So it is a compact, sequentially compact Hausdorff space that is not first countable,
whatever the tower number.
