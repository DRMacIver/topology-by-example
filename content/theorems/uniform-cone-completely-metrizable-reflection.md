---
name: Complete metrizability of a uniform-height cone passes to its original space
kind: transfer
operator: uniform-cone
clauses:
- - ~result.completely-metrizable
  - arg1.completely-metrizable
lean_proof: fun h ↦ by let := h; exact TopologyByExample.UniformCone.isCompletelyMetrizableSpace_of
lean: TopologyByExample.UniformCone.isCompletelyMetrizableSpace_of
status: lean
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) over $X$ is [completely metrizable](../properties/completely-metrizable.md), then $X$ is completely metrizable.

## Proof

The height-one subspace $X \times \{1\}$ is closed in $C_u(X)$ and homeomorphic to $X$. Restricting a compatible complete metric on $C_u(X)$ to this closed subspace yields a compatible complete metric on $X$. $\blacksquare$
