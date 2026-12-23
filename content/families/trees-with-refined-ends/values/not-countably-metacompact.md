---
property: countably-metacompact
when: [ends, not-countably-metacompact]
value: false
status: lean
lean: TopologyByExample.EndTree.Space.not_countablyMetacompactSpace
lean_proof: "TopologyByExample.EndTree.Space.not_countablyMetacompactSpace h_ends h_not_countably_metacompact"
---
The space $Y$ is homeomorphic to a closed subspace of the space, by the [description of the refined topology](../../../glossary/refinement-along-closed-subset.md). [Closed subspaces of countably metacompact spaces are countably metacompact](../../../theorems/closed-subspace-countably-metacompact.md), but $Y$ is not countably metacompact. $\blacksquare$
