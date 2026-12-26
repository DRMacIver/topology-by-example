---
property: pseudocompact
when: [infinite-bottom]
value: false
status: lean
lean: TopologyByExample.TwoSidedGap.Data.not_pseudocompactSpace_of_bottom_infinite
lean_proof: "TopologyByExample.TwoSidedGap.Data.not_pseudocompactSpace_of_bottom_infinite G h_infinite_bottom"
---
If $A_0$ is infinite it witnesses failure of capture. It misses all
$A_\alpha\setminus A_0$ and meets every $B_\alpha$ in a finite set, since
$A_0\subseteq^*A_\alpha$ and $A_\alpha\cap B_\alpha=\varnothing$.
The [capture criterion](../results/capture.md) rules out countable
compactness and [hence pseudocompactness](../results/pseudocompact.md). $\blacksquare$
