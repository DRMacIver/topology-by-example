---
name: If a one-point compactification is perfectly normal, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_onePoint"
---
## Statement

If $X^*$ is [perfectly normal](../properties/perfectly-normal.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, so it is perfectly normal by the theorem that [subspaces of perfectly normal spaces are perfectly normal](subspace-perfectly-normal.md). $\blacksquare$
