---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.TwoSidedGap.Data.seqCompactSpace_iff_towerNumber_eq
    lean_proof: "(TopologyByExample.TwoSidedGap.Data.seqCompactSpace_iff_towerNumber_eq TopologyByExample.TwoSidedGap.towerPartition.cleared TopologyByExample.TwoSidedGap.partitions_cleared).mpr"
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.TwoSidedGap.Data.seqCompactSpace_iff_towerNumber_eq
    lean_proof: "(TopologyByExample.TwoSidedGap.Data.seqCompactSpace_iff_towerNumber_eq TopologyByExample.TwoSidedGap.towerPartition.cleared TopologyByExample.TwoSidedGap.partitions_cleared).not.mpr"
---
The space is [first countable](../../families/two-sided-gaps/values/first-countable.md),
hence [well based](../../theorems/first-countable-implies-well-based.md) and
[radial](../../theorems/well-based-implies-radial.md). Therefore countable
compactness [gives sequential compactness](../../theorems/countably-compact-radial-implies-sequentially-compact.md).
The [converse](../../theorems/sequentially-compact-implies-countably-compact.md)
always holds, so the [same criterion](countably-compact.md) applies. $\blacksquare$
