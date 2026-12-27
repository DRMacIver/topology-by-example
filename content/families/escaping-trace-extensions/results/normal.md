---
name: 'Normal extensions of Lindelöf Hausdorff spaces'
order: 24
when: [hausdorff, lindelof]
status: lean
lean: TopologyByExample.EscapingTraces.Data.normal_iff
---
## Statement

The extension $Y$ is [normal](../../../properties/normal.md)
if and only if $X$ is compact.

## Proof

*Sufficiency.* The extension is [compact](compact.md) and
[Hausdorff](../values/t2.md), hence
[normal](../../../theorems/compact-t2-implies-normal.md).

*Necessity.* A normal [pseudocompact](../values/pseudocompact.md)
[Hausdorff](../values/t2.md) space is
[countably compact](../../../theorems/normal-pseudocompact-r0-implies-countably-compact.md).
Now apply the [countable compactness criterion](countably-compact.md). $\blacksquare$
