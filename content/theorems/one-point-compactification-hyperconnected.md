---
name: If a one-point compactification is hyperconnected, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.hyperconnected, arg1.hyperconnected]
status: lean
lean: TopologyByExample.CoreOnePointTransfers.preirreducibleSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.CoreOnePointTransfers.preirreducibleSpace_of_onePoint"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$ is
[hyperconnected](../properties/hyperconnected.md), then so is $X$.

## Proof

Let $U$ and $V$ be nonempty open subsets of $X$. Since $X$ is an open subspace of $X^*$, both $U$
and $V$ are nonempty open subsets of $X^*$. Because $X^*$ is hyperconnected, $U \cap V$ is
nonempty. $\blacksquare$
