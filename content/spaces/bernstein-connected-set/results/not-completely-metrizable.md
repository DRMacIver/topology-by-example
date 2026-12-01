---
name: No compatible complete metric
status: lean
lean: TopologyByExample.BernsteinPlane.not_completelyMetrizableSpace
---
## Statement

The space $A$ admits no compatible complete metric.

## Proof

If $A$ admitted a compatible complete metric, its
[density](density.md) would make it a
[countable intersection of open plane sets](../../../theorems/dense-completely-metrizable-gdelta.md).
Its complement would then be a countable union of closed plane sets.
Each closed plane set is σ-compact, by intersecting it with the closed balls
of integer radius centred at the origin. Thus the complement of $A$ would
be σ-compact, contradicting the
[complement's failure of σ-compactness](complement-not-sigma-compact.md).
$\blacksquare$
