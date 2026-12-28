---
property: sigma-connected
value: false
when: [not-sigma-connected]
status: lean
lean: TopologyByExample.VerticalBernstein.section_sigma
lean_proof: 'mt (TopologyByExample.VerticalBernstein.section_sigma A.property).mp h_not_sigma_connected'
---
Pull back a nontrivial countable closed partition of the base.
Use the [closed partition criterion](../results/closed-partitions.md). $\blacksquare$
