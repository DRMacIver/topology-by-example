---
name: Spaces of finite Cantor-Bendixson rank are scattered
kind: implication
hypotheses: [finite-cantor-bendixson-rank]
conclusion: scattered
status: lean
lean: TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace
---
## Statement

Every space of
[finite Cantor-Bendixson rank](../properties/finite-cantor-bendixson-rank.md) is
[scattered](../properties/scattered.md).

## Proof

We argue by induction on $n$ such that $X^{(n)} = \varnothing$. For $n = 0$ the
space is empty and vacuously scattered.

Assume the claim holds for $n$, and suppose $X^{(n+1)} = \varnothing$. Let
$S \subseteq X$ be nonempty. If $S$ contains a point $x \notin X^{(1)}$, then
$\{x\}$ is open in $X$ and therefore isolated in $S$. Otherwise
$S \subseteq X^{(1)}$. Since $X^{(1)}$ is closed in $X$, taking the Cantor-Bendixson
derivative inside the subspace $X^{(1)}$ agrees with taking it in $X$, so
$(X^{(1)})^{(n)} = X^{(n+1)} = \varnothing$. By the induction hypothesis, $X^{(1)}$
is scattered, so $S$ contains a point isolated in $S$. $\blacksquare$
