---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.TwoSidedGap.Data.pseudocompactSpace_iff_towerNumber_eq
    lean_proof: "(TopologyByExample.TwoSidedGap.Data.pseudocompactSpace_iff_towerNumber_eq TopologyByExample.TwoSidedGap.towerPartition.cleared TopologyByExample.TwoSidedGap.partitions_cleared).mpr"
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.TwoSidedGap.Data.pseudocompactSpace_iff_towerNumber_eq
    lean_proof: "(TopologyByExample.TwoSidedGap.Data.pseudocompactSpace_iff_towerNumber_eq TopologyByExample.TwoSidedGap.towerPartition.cleared TopologyByExample.TwoSidedGap.partitions_cleared).not.mpr"
---
For two-sided gap spaces [pseudocompactness and countable compactness
coincide](../../families/two-sided-gaps/results/pseudocompact.md).
Here [countable compactness](countably-compact.md) holds exactly when
$\mathfrak t=\aleph_1$. $\blacksquare$
