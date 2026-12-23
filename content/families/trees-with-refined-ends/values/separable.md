---
property: separable
when: [ends]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.separableSpace
lean_proof: "TopologyByExample.EndTree.Space.separableSpace h_ends"
---
The space $K$ is compact and metrizable. So its subset $K\setminus E$ contains a countable set $S$ that is dense in $K\setminus E$, and hence in $K$. Let $U$ be a nonempty open set in the refined topology. It contains $V\setminus E$ for some nonempty open set $V\subseteq K$. The set $V$ contains an element of $S$, and this element belongs to $U$. $\blacksquare$
