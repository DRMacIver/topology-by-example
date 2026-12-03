---
name: Metrizability of a uniform-height cone passes to its original space
kind: transfer
operator: uniform-cone
clauses:
- [~result.metrizable, arg1.metrizable]
status: lean
lean: TopologyByExample.UniformCone.metrizableSpace_of
lean_proof: fun _ ↦ TopologyByExample.UniformCone.metrizableSpace_of
---
## Statement

If the uniform-height cone over $X$ is metrizable, then $X$ is metrizable.

## Proof

The height-one subspace is homeomorphic to $X$. Metrizability passes to
subspaces. $\blacksquare$
