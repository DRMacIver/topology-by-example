---
name: If a one-point compactification is regular, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.regular, arg1.regular]
status: lean
lean: TopologyByExample.regularSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.regularSpace_of_onePoint"
---
## Statement

If $X^*$ is [regular](../properties/regular.md), then so is $X$.

## Proof

The space $X$ is a subspace of $X^*$, so it is regular by the theorem that [subspaces of regular spaces are regular](subspace-regular.md). $\blacksquare$
