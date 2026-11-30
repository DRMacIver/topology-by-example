---
name: If a one-point compactification is extremally disconnected, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.extremally-disconnected, arg1.extremally-disconnected]
status: lean
lean: TopologyByExample.extremallyDisconnected_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.extremallyDisconnected_of_onePoint"
---
## Statement

If $X^*$ is [extremally disconnected](../properties/extremally-disconnected.md), then so
is $X$.

## Proof

Let $U$ be open in $X$. Since $X$ is open in $X^*$, so is $U$, and its closure in $X^*$
is open. The closure of $U$ in the subspace $X$ is the intersection of its closure in
$X^*$ with $X$, an intersection of two open subsets of $X^*$, so it is open in $X^*$ and
hence in $X$. $\blacksquare$
