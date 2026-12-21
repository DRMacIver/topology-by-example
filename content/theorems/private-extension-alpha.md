---
name: Diagonal properties inherited from the private extension
kind: transfer
operator: private-extension
clauses:
  - [~result.alpha-1, arg1.alpha-1]
  - [~result.alpha-1-5, arg1.alpha-1-5]
  - [~result.alpha-2, arg1.alpha-2]
  - [~result.alpha-3, arg1.alpha-3]
  - [~result.alpha-4, arg1.alpha-4]
status: lean
lean: TopologyByExample.Alpha.of_embedding
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.Alpha.of_embedding TopologyByExample.PrivateExtension.embedding.isEmbedding,
   fun _ ↦ TopologyByExample.Alpha.of_embedding TopologyByExample.PrivateExtension.embedding.isEmbedding,
   fun _ ↦ TopologyByExample.Alpha.of_embedding TopologyByExample.PrivateExtension.embedding.isEmbedding,
   fun _ ↦ TopologyByExample.Alpha.of_embedding TopologyByExample.PrivateExtension.embedding.isEmbedding,
   fun _ ↦ TopologyByExample.Alpha.of_embedding TopologyByExample.PrivateExtension.embedding.isEmbedding⟩
---
## Statement

For $k\in\{1,1.5,2,3,4\}$, if the [private extension](../operators/private-extension.md)
of $X$ satisfies $\alpha_k$, then so does $X$.

## Proof

The original space embeds into the extension, and the
[diagonal properties pass to subspaces](alpha-properties-hereditary.md).
$\blacksquare$
