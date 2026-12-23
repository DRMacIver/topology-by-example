---
property: lindelof
when: [ends, not-lindelof]
value: false
status: lean
lean: TopologyByExample.EndTree.Space.not_lindelofSpace
lean_proof: "TopologyByExample.EndTree.Space.not_lindelofSpace h_ends h_not_lindelof"
---
The space $Y$ is homeomorphic to a closed subspace of the space, by the [description of the refined topology](../../../glossary/refinement-along-closed-subset.md). Closed subspaces of Lindelöf spaces are Lindelöf, but $Y$ is not Lindelöf. $\blacksquare$
