---
property: locally-compact
when: [finite-layers]
value: true
status: lean
lean: TopologyByExample.MooreGraphs.Data.locallyCompact_iff
lean_proof: '(TopologyByExample.MooreGraphs.Data.locallyCompact_iff A).mpr h_finite_layers'
---
At a vertex the given star and all later stars are
[compact](../results/compact-stars.md). An edge has a
compact singleton neighbourhood. $\blacksquare$
