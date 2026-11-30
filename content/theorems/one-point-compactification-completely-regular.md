---
name: If a one-point compactification is completely regular, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.completely-regular, arg1.completely-regular]
status: lean
lean: TopologyByExample.completelyRegularSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.completelyRegularSpace_of_onePoint"
---
## Statement

If $X^*$ is [completely regular](../properties/completely-regular.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, so it is completely regular by the theorem that [subspaces of completely regular spaces are completely regular](subspace-completely-regular.md). $\blacksquare$
