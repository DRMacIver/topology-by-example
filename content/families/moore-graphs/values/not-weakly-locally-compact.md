---
property: weakly-locally-compact
when: [unseparated]
value: false
status: lean
lean: TopologyByExample.MooreGraphs.Data.locallyCountable_of_weaklyLocallyCompact
lean_proof: 'fun h ↦ h_unseparated (A.metrizable_iff.mp (A.metrizable_of_locallyCountable (TopologyByExample.MooreGraphs.Data.locallyCountable_of_weaklyLocallyCompact A h)))'
---
A compact neighbourhood at each vertex would give a compact
star there. [Such a star is countable](../results/local-countability.md),
contradicting [failure of local countability](not-locally-countable.md). $\blacksquare$
