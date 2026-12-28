---
name: 'Closed points in a private sequence extension'
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.FiniteLeafExtension.embedding
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.FiniteLeafExtension.embedding.isEmbedding.t1Space,
  fun _ ↦ inferInstance⟩
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
of $X$ is [$T_1$](../properties/t1.md) if and only if $X$ is $T_1$.

## Proof

The original copy of $X$ is a closed subspace, so closedness of
each original singleton is unchanged. The added points are all closed. $\blacksquare$
