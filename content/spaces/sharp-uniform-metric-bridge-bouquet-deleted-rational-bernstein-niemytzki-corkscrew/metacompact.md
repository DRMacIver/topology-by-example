---
value: false
status: lean
lean: TopologyByExample.MetricBridge.plain_metacompactSpace_iff
lean_proof: "mt (TopologyByExample.MetricBridge.plain_metacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false _).mp TopologyByExample.AmalgamBouquetValues.ratCorkscrew_not_metacompactSpace"
---
The space $B$ is [separable](../deleted-rational-bernstein-niemytzki-corkscrew/separable.md) and has a [closed discrete subset of cardinality $\mathfrak c$](../deleted-rational-bernstein-niemytzki-corkscrew/closed-discrete-continuum.md), so it is not Lindelöf. Since [separable metacompact spaces are Lindelöf](../../theorems/separable-metacompact-implies-lindelof.md), it is not metacompact. The bouquet $X$ is metacompact [if and only if $B$ is](../../theorems/sharp-uniform-metric-bridge-bouquet-covering.md). $\blacksquare$
