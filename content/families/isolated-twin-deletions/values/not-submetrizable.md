---
property: submetrizable
when: [selective, many]
value: false
status: lean
lean: TopologyByExample.IsolatedTwins.Data.submetrizable_iff
lean_proof: 'fun h ↦ h_many ((TopologyByExample.IsolatedTwins.Data.submetrizable_iff D h_selective).mp h)'
---
Submetrizability would force $A$ to be countable by the
[compression criterion](../results/compression.md). $\blacksquare$
