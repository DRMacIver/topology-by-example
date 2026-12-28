---
property: locally-connected
value: false
when: [not-locally-connected]
status: lean
lean: TopologyByExample.VerticalBernstein.section_local
lean_proof: 'mt (TopologyByExample.VerticalBernstein.section_local A.property).mp h_not_locally_connected'
---
Images of connected open neighbourhoods would give such a basis on $S$.
Use the [local connectedness criterion](../results/local-connectedness.md). $\blacksquare$
