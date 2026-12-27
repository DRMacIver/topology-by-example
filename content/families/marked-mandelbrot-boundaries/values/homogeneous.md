---
property: homogeneous
value: false
status: lean
lean: TopologyByExample.homogeneousSpace_frontier_markedMandelbrotSet_iff
when: [nondegenerate]
lean_proof: 'fun h => h_nondegenerate (TopologyByExample.homogeneousSpace_frontier_markedMandelbrotSet_iff.mp h)'
---
By the [homogeneity criterion](../results/homogeneity.md) a nontrivial
connected subset of $M_z$ rules out homogeneity. $\blacksquare$
