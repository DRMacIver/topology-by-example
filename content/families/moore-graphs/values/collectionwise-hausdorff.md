---
property: collectionwise-hausdorff
when: [separated]
value: true
status: lean
lean: TopologyByExample.MooreGraphs.Data.collectionwiseHausdorff_iff
lean_proof: '(TopologyByExample.MooreGraphs.Data.collectionwiseHausdorff_iff A).mpr h_separated'
---
Restrict the cutoffs to the vertices of any closed discrete
set and apply the [expansion criterion](../results/expansions.md). $\blacksquare$
