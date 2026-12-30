---
name: 'Monotone normality passes from a nonempty product to both factors'
kind: transfer
operator: product
conditions: [arg2.nonempty]
clauses:
  - [~result.monotonically-normal, arg1.monotonically-normal]
exchange: true
lean_proof: >-
  fun _ ↦ TopologyByExample.monotoneNormal_of_embedding
    (isEmbedding_prodMkLeft (Classical.arbitrary Y))
status: lean
lean: TopologyByExample.monotoneNormal_of_embedding
---
## Statement

If $Y$ is nonempty and $X\times Y$ is
[monotonically normal](../properties/monotonically-normal.md), then
so is $X$. The same holds with the factors exchanged.

## Proof

Fix $y\in Y$. Apply [heredity](subspace-monotonically-normal.md)
to the slice $X\times\{y\}$, which is homeomorphic to $X$.
The other order follows by exchanging coordinates. $\blacksquare$
