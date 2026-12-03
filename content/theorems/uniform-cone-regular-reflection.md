---
name: Regular uniform-height cones have regular bases
kind: transfer
operator: uniform-cone
clauses:
  - [~result.regular, arg1.regular]
status: lean
lean: TopologyByExample.UniformCone.regularSpace_of
lean_proof: "fun _ ↦ TopologyByExample.UniformCone.regularSpace_of"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [regular](../properties/regular.md), then $X$ is regular.

## Proof

The copy $X \times \{1\}$ at height $1$ is a subspace of $C_u(X)$ homeomorphic to $X$. Because the regular property passes to subspaces, $X$ is regular. $\blacksquare$
