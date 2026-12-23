---
value: false
status: lean
lean: TopologyByExample.MetricBridge.plain_metacompactSpace_iff
lean_proof: "mt (TopologyByExample.MetricBridge.plain_metacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false _).mp TopologyByExample.AmalgamBouquetValues.omegaOne_not_metacompactSpace"
---
The space $B=\omega_1$ is countably compact, because [the closure of every countable subset is compact](../omega-one/omega-bounded.md), and it is [not compact](../omega-one/compact.md). Since [countably compact metacompact spaces are compact](../../theorems/metacompact-countably-compact-implies-compact.md), it is not metacompact. The bouquet $X$ is metacompact [if and only if $B$ is](../../theorems/sharp-uniform-metric-bridge-bouquet-covering.md). $\blacksquare$
