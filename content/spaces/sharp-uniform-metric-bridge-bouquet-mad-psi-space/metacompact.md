---
value: false
status: lean
lean: TopologyByExample.MetricBridge.plain_metacompactSpace_iff
lean_proof: "mt (TopologyByExample.MetricBridge.plain_metacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false _).mp TopologyByExample.AmalgamBouquetValues.psi_not_metacompactSpace"
---
The space $B$ is Hausdorff and [zero-dimensional](../mad-psi-space/zero-dimensional.md), hence completely regular, and it is [pseudocompact](../mad-psi-space/pseudocompact.md) but [not countably compact](../mad-psi-space/countably-compact.md). Since [completely regular pseudocompact metacompact spaces are compact](../../theorems/completely-regular-pseudocompact-metacompact-implies-compact.md), it is not metacompact. The bouquet $X$ is metacompact [if and only if $B$ is](../../theorems/sharp-uniform-metric-bridge-bouquet-covering.md). $\blacksquare$
