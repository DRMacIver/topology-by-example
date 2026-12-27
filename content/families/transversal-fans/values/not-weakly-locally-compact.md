---
property: weakly-locally-compact
when: [full]
value: false
status: lean
lean: TopologyByExample.TransversalFans.Data.Full.not_weaklyLocallyCompact
lean_proof: 'by let := h_full.1; exact TopologyByExample.TransversalFans.Data.Full.not_weaklyLocallyCompact h_full.2'
---
A [compact set](../results/compact.md) is countable,
whereas each neighbourhood of a tip
[is uncountable](not-locally-countable.md). $\blacksquare$
