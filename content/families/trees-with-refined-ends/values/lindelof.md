---
property: lindelof
when: [ends, lindelof]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.lindelofSpace
lean_proof: "TopologyByExample.EndTree.Space.lindelofSpace h_ends h_lindelof"
---
The closed subset $E$ of the metrizable space $K$ is a countable intersection of open sets. So $K\setminus E$ is a union of countably many closed subsets $F_n$ of $K$. They are compact, and also compact in the refined topology, because the two topologies agree on $K\setminus E$. The set $E$ is homeomorphic to $Y$ in the refined topology. So the space is a union of countably many Lindelöf subspaces, and it is Lindelöf. $\blacksquare$
