---
name: The one-point compactification of a zero-dimensional, weakly locally compact space is zero-dimensional
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.zero-dimensional, ~arg1.weakly-locally-compact, result.zero-dimensional]
status: lean
lean: TopologyByExample.zeroDimensionalSpace_onePoint
lean_proof: "fun _ _ ↦ TopologyByExample.zeroDimensionalSpace_onePoint"
---
## Statement

If $X$ is [zero-dimensional](../properties/zero-dimensional.md) and
[weakly locally compact](../properties/weakly-locally-compact.md), then $X^*$ is
zero-dimensional.

## Proof

*Compact open and closed sets.* Let $W$ be open in $X$ and $x \in W$. Choose a
compact neighbourhood $K$ of $x$; by zero-dimensionality some set $U$, open and
closed in $X$, satisfies $x \in U \subseteq W \cap \operatorname{int} K$. Then $U$
is a closed subset of the compact set $K$, so it is compact. Such a set $U$ is open
and closed in $X^*$: it is open in $X$, which is open in $X^*$; and its complement
$\{\infty\} \cup (X \setminus U)$ is open, by the definition of the topology of
$X^*$, since $U$ is closed in $X$ and compact.

*At a point of $X$.* Let $W$ be open in $X^*$ and $x \in W \cap X$. Then $W \cap X$
is open in $X$, and the first part gives a set $U$, open and closed in $X^*$, with
$x \in U \subseteq W$.

*At $\infty$.* Let $W$ be open in $X^*$ with $\infty \in W$. Then $L = X \setminus W$
is compact. By the first part (with $W = X$), every $y \in L$ lies in a compact set
$U_y$ open and closed in $X$. Finitely many of them cover $L$; their union $V$ ($V = \emptyset$ if $L$ is
empty) is a
compact set open and closed in $X$, so open and closed in $X^*$ by the first part.
Then $X^* \setminus V$ is open and closed in $X^*$, contains $\infty$, and lies in
$W$, since $V \supseteq L$. $\blacksquare$
