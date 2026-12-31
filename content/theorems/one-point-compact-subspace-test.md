---
name: 'Testing compactness of sets containing the point at infinity'
kind: general
concerns:
  properties: [compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.compact_iff
---
## Statement

In the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ of any space $X$, let $\infty\in A\subseteq X^*$. Then $A$ is
[compact](../properties/compact.md) if and only if $A\cap K$ is compact
for every closed compact subset $K$ of $X$.

## Proof

Each such $K$ is closed in $X^*$, so necessity follows by taking
closed subspaces.

Conversely, in an open cover of $A$ by open subsets of $X^*$, choose
one member $U$ containing $\infty$. Its complement is a closed compact
subset $K$ of $X$. Take a finite subcover of $A\cap K$ and add $U$.
$\blacksquare$
