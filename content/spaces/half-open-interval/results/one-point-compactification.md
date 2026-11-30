---
name: 'The one-point compactification is $[0, 1]$'
status: lean
lean: TopologyByExample.HalfOpenInterval.nonempty_onePoint_homeomorph_Icc
order: 2
references:
  - {source: willard, locator: "19.1", note: "$[0, 1]$ as a compactification of $[0, 1)$"}
---
## Statement

The [one-point compactification](../../../operators/one-point-compactification.md)
$J^*$ of $J = [0, 1)$ is homeomorphic to the unit interval $I = [0, 1]$.

## Proof

Write $J^* = J \cup \{\infty\}$ and define $h : J^* \to I$ by $h(t) = t$ for
$t \in J$ and $h(\infty) = 1$. It is a bijection. We show that it is continuous.
Let $U$ be open in $I$.

*If $1 \notin U$.* Then $h^{-1}(U) = U \subseteq J$, and $U = U \cap J$ is open in
$J$. An open set of $J$ is open in $J^*$, so $h^{-1}(U)$ is open.

*If $1 \in U$.* Then $h^{-1}(U) = \{\infty\} \cup (U \cap J)$. Its trace
$U \cap J$ on $J$ is open in $J$. Its complement in $J$ is $K = I \setminus U$, a
closed subset of the compact space $I$, so compact; it lies in $J$, since
$1 \in U$, so it is a compact subset of $J$, and closed in $J$. So $h^{-1}(U)$ is
open in $J^*$.

The space $J^*$ is compact: an open cover has a member $W$ containing $\infty$,
whose complement in $J$ is compact and so covered by finitely many members. The
space $I$ is Hausdorff. A continuous bijection from a compact space to a
Hausdorff space is a homeomorphism, since it maps closed, hence compact, sets to
compact, hence closed, sets. So $h$ is a homeomorphism. $\blacksquare$
