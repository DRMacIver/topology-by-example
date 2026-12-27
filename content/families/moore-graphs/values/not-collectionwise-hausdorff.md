---
property: collectionwise-hausdorff
when: [unseparated]
value: false
status: lean
lean: TopologyByExample.MooreGraphs.Data.collectionwiseHausdorff_iff
lean_proof: 'mt (TopologyByExample.MooreGraphs.Data.collectionwiseHausdorff_iff A).mp h_unseparated'
---
The [vertices](../results/vertices.md) are closed and [discrete](../results/discrete-vertices.md).
Any disjoint open expansion of them would
[give cutoffs](../results/expansions.md) separating $V$. $\blacksquare$
