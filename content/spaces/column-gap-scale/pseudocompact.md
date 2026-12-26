---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.ColumnGap.Data.pseudocompactSpace_iff_boundingNumber_eq
    lean_proof: '(TopologyByExample.ColumnGap.Data.pseudocompactSpace_iff_boundingNumber_eq TopologyByExample.ColumnGap.scalePartition.cleared (TopologyByExample.ColumnGap.scalePartition.cleared_partitions TopologyByExample.ColumnGap.partitions_scale) TopologyByExample.ColumnGap.scalePartition.cleared_bottom).mpr'
  - axioms: [~bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.ColumnGap.Data.pseudocompactSpace_iff_boundingNumber_eq
    lean_proof: '(TopologyByExample.ColumnGap.Data.pseudocompactSpace_iff_boundingNumber_eq TopologyByExample.ColumnGap.scalePartition.cleared (TopologyByExample.ColumnGap.scalePartition.cleared_partitions TopologyByExample.ColumnGap.partitions_scale) TopologyByExample.ColumnGap.scalePartition.cleared_bottom).not.mpr'
---
Apply the [pseudocompactness criterion for a scale partition with empty
initial layers](../../families/column-gaps/results/scale.md). $\blacksquare$
