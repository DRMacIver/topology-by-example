---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.TwoSidedGap.Data.countablyCompactSpace_iff_towerNumber_eq
    lean_proof: "(TopologyByExample.TwoSidedGap.Data.countablyCompactSpace_iff_towerNumber_eq TopologyByExample.TwoSidedGap.towerPartition.cleared TopologyByExample.TwoSidedGap.partitions_cleared).mpr"
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.TwoSidedGap.Data.countablyCompactSpace_iff_towerNumber_eq
    lean_proof: "(TopologyByExample.TwoSidedGap.Data.countablyCompactSpace_iff_towerNumber_eq TopologyByExample.TwoSidedGap.towerPartition.cleared TopologyByExample.TwoSidedGap.partitions_cleared).not.mpr"
---
With empty bottom layers and $A_\alpha\cup B_\alpha=H_\alpha$ for
$\alpha>0$, [countable compactness is equivalent to $\mathfrak t=\aleph_1$](../../families/two-sided-gaps/results/tower-number.md). $\blacksquare$
