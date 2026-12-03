---
name: Normal uniform-height cones have normal bases
kind: transfer
operator: uniform-cone
clauses:
  - [~result.normal, arg1.normal]
status: lean
lean: TopologyByExample.UniformCone.normalSpace_of
lean_proof: "fun _ ↦ TopologyByExample.UniformCone.normalSpace_of"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [normal](../properties/normal.md), then $X$ is normal.

## Proof

The copy $X \times \{1\}$ at height $1$ is a closed subspace of $C_u(X)$ homeomorphic to $X$. Because the normal property passes to closed subspaces, $X$ is normal. $\blacksquare$
