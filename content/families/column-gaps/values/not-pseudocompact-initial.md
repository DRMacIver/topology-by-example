---
property: pseudocompact
when: [infinite-bottom]
value: false
status: lean
lean: TopologyByExample.ColumnGap.Data.not_pseudocompactSpace_of_bottom_infinite
lean_proof: "TopologyByExample.ColumnGap.Data.not_pseudocompactSpace_of_bottom_infinite C h_infinite_bottom"
---
The infinite set $A_0$ meets each column finitely and misses all
$A_\alpha\setminus A_0$. It meets $B_\alpha$ in a finite set because
$A_0\subseteq^* A_\alpha$ and $A_\alpha\cap B_\alpha=\varnothing$.
Apply the [pseudocompactness test](../results/coverage.md). $\blacksquare$
