---
name: 'The second derivative and the full dichotomy'
order: 3
status: lean
lean: TopologyByExample.TaggedLevels.Compactum.derivatives
---
## Statement

Writing $X'$ and $X''$ for the first and second
[Cantor–Bendixson derivatives](../../../properties/finite-cantor-bendixson-rank.md),
one has
$$
|X|=|X'|=\mathfrak b,\qquad
X''=\{\infty\}=\{x\in X\mid
  \text{the full transversal dichotomy fails at }x\}.
$$

## Proof

*The derivatives.* Each tip is nonisolated, since $C_f$ is infinite.
The [finite cover argument](convergence.md) shows that a compact subset
of $Y$ meets only finitely many tips. Every neighbourhood of $\infty$
therefore contains all but finitely many of them. This gives
$X'=\{\infty\}\cup\{p_f\mid f\in S\}$. The tips are isolated in $X'$,
whereas $\infty$ is still nonisolated. The two cardinalities follow
from $|S|=\mathfrak b$ and
[$\mathfrak b>\aleph_0$](../../../theorems/bounding-dominating-splitting-numbers.md).

*The dichotomy.* The [levels on the first tag](../full-transversal-dichotomy.md)
give failure at $\infty$. Each point $x$ of $Y$ has a decreasing
countable neighbourhood base $(U_n)$ in $X$. At a tip one may delete
longer and longer finite initial segments of an enumeration of its trace.
Given countably infinite sets $A_n$ converging to $x$, the union
$\bigcup_n(A_n\cap U_n)$ contains all but finitely many points of
each $A_n$. It converges to $x$, since for each $j$ only the finitely
many indices $n<j$ can contribute points outside $U_j$, and each
contributes only finitely many. This gives the first alternative of
the [full dichotomy](../../../properties/full-transversal-dichotomy.md).
$\blacksquare$
