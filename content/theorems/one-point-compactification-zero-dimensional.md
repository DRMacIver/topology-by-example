---
name: If a one-point compactification is zero-dimensional, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.zero-dimensional, arg1.zero-dimensional]
status: lean
lean: TopologyByExample.zeroDimensionalSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.zeroDimensionalSpace_of_onePoint"
---
## Statement

If $X^*$ is [zero-dimensional](../properties/zero-dimensional.md), then so is $X$.

## Proof

Let $W$ be open in $X$ and $x \in W$. Since $X$ is open in $X^*$, so is $W$, and
some set $U$, open and closed in $X^*$, satisfies $x \in U \subseteq W$. Since
$U \subseteq X$, it is open and closed in the subspace $X$. $\blacksquare$
