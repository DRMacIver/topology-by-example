---
name: 'If the closure of a countable set in a $T_1$ space has a discrete subset of size $\mathfrak c$, it has a separable subspace that is neither normal nor countably paracompact'
kind: general
concerns:
  properties: [t1, separable, normal, completely-normal, countably-paracompact, closed-discrete-continuum]
status: lean
lean: TopologyByExample.BoundaryGerms.separable_obstruction
---
## Statement

Let $A$ be a countable subset of a [$T_1$](../properties/t1.md)
space $X$. Suppose $\overline A$ contains a discrete subset
of size at least $\mathfrak c$. Then $\overline A$ contains
a [separable](../properties/separable.md) subspace which is
neither [normal](../properties/normal.md) nor
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $E\subseteq\overline A$ be such a discrete set. For each
$x\in E$ choose an open $U_x$ meeting $E$ only at $x$. Then
$U_x\setminus\{x\}$ is open and misses $E$, so $U_x$ also meets
$\overline E$ only at $x$.

The union of the $U_x$ intersects $\overline A$ in an open
subspace $S$ of $\overline A$. The set $A\cap S$ is countable
and dense in $S$. Since $E=\overline E\cap S$ is closed in $S$,
apply Jones's lemma in its
[normal](jones-lemma-implies-not-normal.md) and
[countably paracompact](jones-lemma-implies-not-countably-paracompact.md)
forms. $\blacksquare$
