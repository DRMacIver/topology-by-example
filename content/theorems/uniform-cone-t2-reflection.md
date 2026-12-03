---
name: Hausdorff uniform-height cones have Hausdorff bases
kind: transfer
operator: uniform-cone
clauses:
  - [~result.t2, arg1.t2]
status: lean
lean: TopologyByExample.UniformCone.t2Space_of
lean_proof: "fun _ ↦ TopologyByExample.UniformCone.t2Space_of"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [Hausdorff](../properties/t2.md), then $X$ is Hausdorff.

## Proof

The copy $X \times \{1\}$ at height $1$ is a subspace of $C_u(X)$ homeomorphic to $X$. Because the Hausdorff property passes to subspaces, $X$ is Hausdorff. $\blacksquare$
