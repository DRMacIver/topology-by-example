---
property: countably-metacompact
when: [ends, perfect]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.countablyMetacompactSpace
lean_proof: "TopologyByExample.EndTree.Space.countablyMetacompactSpace h_ends h_perfect"
---
We show that every open set $U$ in the refined topology is a union of countably many closed sets. The set $U\setminus E$ is open in the metrizable space $K$. So it is a union of countably many closed subsets of $K$, and these are also closed in the refined topology. By assumption, the open set $j^{-1}(U)$ is a union of countably many closed subsets of $Y$. Their images under $j$ are closed in the refined topology.

So every closed set in the refined topology is a countable intersection of open sets, that is, a $G_\delta$ set. The space is countably metacompact, because [spaces whose closed sets are $G_\delta$ sets are countably metacompact](../../../theorems/closed-gdelta-implies-countably-metacompact.md). $\blacksquare$
