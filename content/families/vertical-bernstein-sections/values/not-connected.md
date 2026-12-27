---
property: connected
value: false
when: [not-connected]
status: lean
lean: TopologyByExample.VerticalBernstein.section_connected
lean_proof: 'mt (TopologyByExample.VerticalBernstein.section_connected A.property).mp h_not_connected'
---
The continuous projection is onto, so a separation of the base pulls back.
Use the [connectedness criterion](../results/connectedness.md). $\blacksquare$
