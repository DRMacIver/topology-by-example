---
name: Compactness of a uniform-height cone passes to its original space
kind: transfer
operator: uniform-cone
clauses:
  - [~result.compact, arg1.compact]
status: lean
lean: TopologyByExample.UniformCone.compactSpace_iff
lean_proof: "fun h ↦ TopologyByExample.UniformCone.compactSpace_iff.mp h"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is compact, then $X$ is compact.

## Proof

The copy $X \times \{1\}$ at height $1$ is a closed subspace of $C_u(X)$ homeomorphic to $X$. As a closed subspace of a compact space, $X$ is compact. $\blacksquare$
