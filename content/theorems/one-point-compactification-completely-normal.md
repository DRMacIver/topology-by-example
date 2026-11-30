---
name: If a one-point compactification is completely normal, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.completely-normal, arg1.completely-normal]
status: lean
lean: TopologyByExample.completelyNormalSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.completelyNormalSpace_of_onePoint"
---
## Statement

If $X^*$ is [completely normal](../properties/completely-normal.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, so it is completely normal by the theorem that [subspaces of completely normal spaces are completely normal](subspace-completely-normal.md). $\blacksquare$
