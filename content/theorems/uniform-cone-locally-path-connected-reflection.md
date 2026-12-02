---
name: Local path connectedness of a uniform-height cone passes to its original space
kind: transfer
operator: uniform-cone
clauses:
- - ~result.locally-path-connected
  - arg1.locally-path-connected
lean_proof: fun h ↦ by let := h; exact TopologyByExample.UniformCone.locallyPathConnectedSpace_of
lean: TopologyByExample.UniformCone.locallyPathConnectedSpace_of
status: lean
---
## Statement

If the uniform-height cone over $X$ is locally path connected, then $X$ is locally path connected.

## Proof

The positive-height part is an open subspace, so it is locally path connected. Its projection onto $X$ is an open continuous surjection. Local path connectedness passes through this quotient map. $\blacksquare$
