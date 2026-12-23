---
property: sigma-compact
when: [ends, sigma-compact]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.sigmaCompactSpace
lean_proof: "TopologyByExample.EndTree.Space.sigmaCompactSpace h_ends h_sigma_compact"
---
The closed subset $E$ of the metrizable space $K$ is a countable intersection of open sets. So $K\setminus E$ is a union of countably many closed subsets $F_n$ of $K$. They are compact, and also compact in the refined topology, because the two topologies agree on $K\setminus E$. The set $E$ is homeomorphic to $Y$ in the refined topology, so it is also a union of countably many compact sets. $\blacksquare$
