---
name: 'Monotone normality passes from a one-point compactification to the space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.monotonically-normal, arg1.monotonically-normal]
lean_proof: >-
  fun _ ↦ TopologyByExample.monotoneNormal_of_embedding
    OnePoint.isOpenEmbedding_coe.isEmbedding
status: lean
lean: TopologyByExample.monotoneNormal_of_embedding
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [monotonically normal](../properties/monotonically-normal.md),
so is $X$.

## Proof

The original space embeds as the complement of the added point.
Apply [heredity](subspace-monotonically-normal.md). $\blacksquare$
