---
name: Completely normal uniform-height cones have completely normal bases
kind: transfer
operator: uniform-cone
clauses:
  - [~result.completely-normal, arg1.completely-normal]
status: lean
lean: TopologyByExample.UniformCone.completelyNormalSpace_of
lean_proof: "fun _ ↦ TopologyByExample.UniformCone.completelyNormalSpace_of"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [completely normal](../properties/completely-normal.md), then $X$ is completely normal.

## Proof

The copy $X \times \{1\}$ at height $1$ is a subspace of $C_u(X)$ homeomorphic to $X$. Because the completely normal property passes to subspaces, $X$ is completely normal. $\blacksquare$
