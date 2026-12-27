---
property: gdelta-diagonal
when: [unlabelled]
value: false
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.diagonal_iff
lean_proof: 'fun h ↦ h_unlabelled (M.diagonal_iff.mp h)'
---
By the [diagonal test](../results/diagonal.md), a $G_\delta$-diagonal
would supply a table of labels with independent neighbourhoods. $\blacksquare$
