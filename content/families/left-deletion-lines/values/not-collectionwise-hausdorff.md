---
property: collectionwise-hausdorff
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_collectionwise
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_collectionwise h_thin'
when: [thin]
---
Take a strictly increasing sequence with ordinary limit $x$.
Together with $x$ it forms a closed discrete set by the right gap
argument for [layers](../results/layers.md). If the points had
pairwise disjoint open neighbourhoods, the closure of the one about
$x$ would miss every sequence point. But that closed neighbourhood
contains an [ordinary neighbourhood](not-regular.md) of $x$. $\blacksquare$
