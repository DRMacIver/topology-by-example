---
value: true
status: lean
lean: TopologyByExample.MetricBridge.plain_countablyParacompactSpace_iff
lean_proof: "(TopologyByExample.MetricBridge.plain_countablyParacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false _).mpr inferInstance"
---
The space $B$ is countably compact, because [the closure of every countable subset is compact](../omega-one/omega-bounded.md). So every countable open cover has a finite subcover, which is a locally finite refinement, and $B$ is countably paracompact. The bouquet $X$ is countably paracompact [if and only if $B$ is](../../theorems/sharp-uniform-metric-bridge-bouquet-covering.md). $\blacksquare$
