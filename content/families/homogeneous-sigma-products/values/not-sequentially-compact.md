---
property: sequentially-compact
value: false
when: [not-sequentially-compact]
status: lean
lean: TopologyByExample.HomogeneousSigma.seqCompact_iff
lean_proof: 'fun h ↦ h_not_sequentially_compact (TopologyByExample.HomogeneousSigma.seqCompact_iff.mp h)'
---
Sequential compactness would
[descend to the factor](../results/compactness.md). $\blacksquare$
