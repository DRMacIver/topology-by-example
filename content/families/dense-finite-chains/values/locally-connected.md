---
property: locally-connected
value: true
status: lean
lean: TopologyByExample.FibreChain.locallyConnectedSpace_iff
lean_proof: "TopologyByExample.FibreChain.locallyConnectedSpace_iff.mpr inferInstance"
---
Given an open neighbourhood $U$ of $z$, its projection is open.
Choose a connected open neighbourhood $V$ of the projection of $z$
inside the projection of $U$. Intersect $U$ with the inverse image of
$V$. This open neighbourhood of $z$ contains the top section over $V$
as a connected dense subspace, so is connected. $\blacksquare$
