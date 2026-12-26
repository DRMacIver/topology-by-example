---
property: locally-relatively-compact
value: false
status: lean
lean: TopologyByExample.MarkedScottSum.not_locallyRelativelyCompact
---
Local relative compactness passes to the clopen summand $P_A$ by
intersecting neighbourhoods and their compact closures with it.
Since $P_A$ is [ultraconnected](../results/tower-ultraconnected.md),
this would make it [compact](../../../theorems/locally-relatively-compact-ultraconnected-implies-compact.md),
contrary to its [open cover without a finite subcover](not-countably-compact.md). $\blacksquare$
