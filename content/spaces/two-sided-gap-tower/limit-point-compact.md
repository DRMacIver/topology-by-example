---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.TwoSidedGap.Data.limitPointCompact_iff_towerNumber_eq
    lean_proof: "(TopologyByExample.TwoSidedGap.Data.limitPointCompact_iff_towerNumber_eq TopologyByExample.TwoSidedGap.towerPartition.cleared TopologyByExample.TwoSidedGap.partitions_cleared).mpr"
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.TwoSidedGap.Data.limitPointCompact_iff_towerNumber_eq
    lean_proof: "(TopologyByExample.TwoSidedGap.Data.limitPointCompact_iff_towerNumber_eq TopologyByExample.TwoSidedGap.towerPartition.cleared TopologyByExample.TwoSidedGap.partitions_cleared).not.mpr"
---
By [$T_1$](../../families/two-sided-gaps/values/t1.md), limit point
compactness [gives countable compactness](../../theorems/t1-limit-point-compact-implies-countably-compact.md).
The [converse](../../theorems/countably-compact-implies-limit-point-compact.md)
holds in every space. Hence the [criterion for countable compactness](countably-compact.md)
applies here too. $\blacksquare$
