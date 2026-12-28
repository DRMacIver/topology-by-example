---
property: totally-disconnected
value: false
status: lean
lean: TopologyByExample.homeomorph_cantor_markedMandelbrotSet_iff
when: [nondegenerate]
lean_proof: 'fun h => h_nondegenerate (totallyDisconnectedSpace_subtype_iff.mp h)'
---
The assumed nontrivial connected subset rules out total disconnectedness. $\blacksquare$
