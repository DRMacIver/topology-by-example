---
property: compact
value: false
when: [other]
status: lean
lean: TopologyByExample.UltrafilterIntervals.Domain.compactSpace_iff
lean_proof: 'fun h ↦ h_other (D.compactSpace_iff.mp h)'
---
Compactness would give a
[finite decomposition](../results/compactness.md) of $U$ into bounded
open intervals, contrary to hypothesis. $\blacksquare$
