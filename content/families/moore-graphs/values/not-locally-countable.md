---
property: locally-countable
when: [unseparated]
value: false
status: lean
lean: TopologyByExample.MooreGraphs.Data.metrizable_of_locallyCountable
lean_proof: 'fun h ↦ h_unseparated (A.metrizable_iff.mp (TopologyByExample.MooreGraphs.Data.metrizable_of_locallyCountable A h))'
---
Local countability would allow
[shrinking the stars to disjoint ones](../results/countable-stars.md),
contradicting failure of the [cutoff test](../results/metrizability.md). $\blacksquare$
