---
name: Stationarily many common fixed points
status: lean
lean: TopologyByExample.ChartOrdinal.fixed_points
order: 10
---
## Statement

Every countable family of continuous self-injections fixes every
ordinal in a common stationary subset of $\omega_1$.

## Proof

The [clopen initial segments](../../../theorems/good-ordinal-dowker.md)
show that the topology refines the order topology. The space has
[countable extent](../countable-extent.md), so the [common fixed
point theorem for ordinal refinements](../../../theorems/ordinal-injections-common-fixed-points.md)
applies. $\blacksquare$
