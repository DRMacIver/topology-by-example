---
name: Local connectedness of a uniform-height cone passes to its original space
kind: transfer
operator: uniform-cone
clauses:
- [~result.locally-connected, arg1.locally-connected]
status: lean
lean: TopologyByExample.UniformCone.locallyConnectedSpace_of
lean_proof: fun _ ↦ TopologyByExample.UniformCone.locallyConnectedSpace_of
---
## Statement

If the uniform-height cone over $X$ is locally connected, then $X$ is locally
connected.

## Proof

The positive-height part is the open subspace $X\times(0,1]$, so it is locally
connected. Projection onto $X$ is an open continuous surjection. Local
connectedness passes through this quotient map. $\blacksquare$
