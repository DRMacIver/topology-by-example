---
name: Second countability of a uniform-height cone passes to its original space
kind: transfer
operator: uniform-cone
clauses:
  - [~result.second-countable, arg1.second-countable]
status: lean
lean: TopologyByExample.UniformCone.secondCountableTopology_of_uniformCone
lean_proof: "fun _ ↦ TopologyByExample.UniformCone.secondCountableTopology_of_uniformCone"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [second countable](../properties/second-countable.md), then $X$ is second countable.

## Proof

The copy $X \times \{1\}$ at height $1$ is a subspace of $C_u(X)$ homeomorphic to $X$. Intersecting a countable open base of $C_u(X)$ with $X \times \{1\}$ gives a countable open base of $X$. $\blacksquare$
