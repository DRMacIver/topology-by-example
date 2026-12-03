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

If the [uniform-height cone](../operators/uniform-cone.md) over $X$ is [metrizable](../properties/metrizable.md), then $X$ is metrizable.

## Proof

The height-one subspace $X \times \{1\}$ is homeomorphic to $X$, and metrizability passes to subspaces. $\blacksquare$
