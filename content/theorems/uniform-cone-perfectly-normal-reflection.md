---
name: Perfectly normal uniform-height cones have perfectly normal bases
kind: transfer
operator: uniform-cone
clauses:
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.UniformCone.perfectlyNormalSpace_of
lean_proof: "fun _ ↦ TopologyByExample.UniformCone.perfectlyNormalSpace_of"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [perfectly normal](../properties/perfectly-normal.md), then $X$ is perfectly normal.

## Proof

The copy $X \times \{1\}$ at height $1$ is a subspace of $C_u(X)$ homeomorphic to $X$. Because the perfectly normal property passes to subspaces, $X$ is perfectly normal. $\blacksquare$
