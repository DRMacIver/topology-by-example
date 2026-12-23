---
property: sequential
when: [ends, not-sequential]
value: false
status: lean
lean: TopologyByExample.EndTree.Space.not_sequentialSpace
lean_proof: "TopologyByExample.EndTree.Space.not_sequentialSpace h_ends h_not_sequential"
---
The space $Y$ is homeomorphic to a closed subspace of the space, by the [description of the refined topology](../../../glossary/refinement-along-closed-subset.md). [Closed subspaces of sequential spaces are sequential](../../../theorems/closed-subspace-sequential.md), but $Y$ is not sequential. $\blacksquare$
