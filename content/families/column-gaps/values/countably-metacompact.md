---
property: countably-metacompact
value: true
status: lean
lean: TopologyByExample.ColumnGap.Data.countablyMetacompactSpace
lean_proof: "TopologyByExample.ColumnGap.Data.countablyMetacompactSpace C"
---
The two [closed ordinal sides](../results/ordinal-sides.md) have
[countably compact union](../../two-sided-gaps/values/countably-paracompact.md).
Their complement is open and countable, hence
[Lindelöf](../../../theorems/countable-implies-lindelof.md). As a subspace
of the [zero-dimensional](zero-dimensional.md) space $Y$ it is
[completely regular](../../../theorems/zero-dimensional-implies-completely-regular.md)
and hence [regular](../../../theorems/completely-regular-implies-regular.md),
so it is [paracompact](../../../theorems/regular-lindelof-implies-paracompact.md),
[metacompact](../../../theorems/paracompact-implies-metacompact.md)
and [countably metacompact](../../../theorems/metacompact-implies-countably-metacompact.md).
Now apply the [open subspace criterion](../../../theorems/open-countably-metacompact-countably-compact-complement.md).
$\blacksquare$
