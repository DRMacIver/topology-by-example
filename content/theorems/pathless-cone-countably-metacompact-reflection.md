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

If the uniform cone with lexicographic height over $X$ is countably
metacompact, then $X$ is countably metacompact.

## Proof

The top-height copy of $X$ is a closed subspace of the cone.
Countable metacompactness passes to closed subspaces. $\blacksquare$
