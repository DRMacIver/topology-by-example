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

If the uniform-height cone over $X$ is completely metrizable, then $X$ is completely metrizable.

## Proof

The height-one copy of $X$ is closed in the cone. Restricting a compatible complete metric to that closed copy gives a compatible complete metric on $X$. $\blacksquare$
