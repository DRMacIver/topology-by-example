---
property: metrizable
value: true
status: lean
lean: TopologyByExample.RigidSlots.onePoint_metrizableSpace
---
The [slot sum](../../rigid-slot-sums/index.md) is Hausdorff and each point has a compact slot as a neighbourhood. Thus the compactification is [Hausdorff](../../../theorems/one-point-compactification-t2.md) and, being [compact](compact.md), is [normal](../../../theorems/compact-t2-implies-normal.md), hence regular since singletons are closed. Each slot has a countable base as a subspace of the Hilbert cube. Combining these bases with the [neighbourhood base at $\infty$](../index.md) gives a countable base, since the countable set of slots has only countably many finite subsets. The [Urysohn metrization theorem](../../../theorems/regular-t2-second-countable-implies-metrizable.md) now applies. $\blacksquare$
