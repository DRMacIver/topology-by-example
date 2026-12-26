---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.ColumnGap.Data.pseudonormalSpace_iff_boundingNumber_ne
    lean_proof: 'fun h hp ↦ (TopologyByExample.ColumnGap.Data.pseudonormalSpace_iff_boundingNumber_ne TopologyByExample.ColumnGap.scalePartition.cleared (TopologyByExample.ColumnGap.scalePartition.cleared_partitions TopologyByExample.ColumnGap.partitions_scale)).mp hp h'
  - axioms: [~bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.ColumnGap.Data.pseudonormalSpace_iff_boundingNumber_ne
    lean_proof: '(TopologyByExample.ColumnGap.Data.pseudonormalSpace_iff_boundingNumber_ne TopologyByExample.ColumnGap.scalePartition.cleared (TopologyByExample.ColumnGap.scalePartition.cleared_partitions TopologyByExample.ColumnGap.partitions_scale)).mpr'
---
[Pseudonormality](../../families/column-gaps/results/cutoff.md)
is equivalent to the existence of a common cutoff.
For the scale partition this happens
[exactly when $\mathfrak b>\aleph_1$](../../families/column-gaps/results/scale-cutoff.md).
$\blacksquare$
