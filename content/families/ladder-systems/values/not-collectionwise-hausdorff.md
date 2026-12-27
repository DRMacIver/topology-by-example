---
property: collectionwise-hausdorff
when: [unseparated]
value: false
status: lean
lean: TopologyByExample.LadderSystems.Data.collectionwiseHausdorff_iff
lean_proof: 'fun h ↦ h_unseparated (A.metrizable_iff.mp ((TopologyByExample.LadderSystems.Data.collectionwiseHausdorff_iff A).mp h))'
---
A disjoint expansion of the [closed](../results/closed-tips.md)
[discrete](../results/discrete-tips.md) set of tips would
[give disjoint tails](../results/metric.md). $\blacksquare$
