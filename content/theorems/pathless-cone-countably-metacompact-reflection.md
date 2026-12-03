---
name: Countable metacompactness of a lexicographic cone passes to its original space
kind: transfer
operator: pathless-cone
clauses:
  - [~result.countably-metacompact, arg1.countably-metacompact]
lean: TopologyByExample.PathlessCone.countablyMetacompactSpace_of
lean_proof: fun h ↦ by let := h; exact TopologyByExample.PathlessCone.countablyMetacompactSpace_of
status: lean
---
## Statement

If the [uniform cone with lexicographic height](../operators/pathless-cone.md)
over $X$ is [countably metacompact](../properties/countably-metacompact.md),
then $X$ is countably metacompact.

## Proof

The copy $X \times \{1_K\}$ at top height is a closed subspace of $C_K(X)$
homeomorphic to $X$. Since
[countable metacompactness passes to closed subspaces](closed-subspace-countably-metacompact.md),
$X$ is countably metacompact. $\blacksquare$
