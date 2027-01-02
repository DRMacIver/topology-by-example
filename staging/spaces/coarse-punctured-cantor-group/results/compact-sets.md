---
name: Compact sets
order: 3
status: lean
lean: TopologyByExample.TamePieces.isClosed_image_of_isCompact
---
## Statement

Every compact subset of the space $W$ is closed in $C$.

## Proof

Let $K\subseteq W$ be compact, and let $u_n\in K$ converge to $x$ in $C$. Suppose that $x\notin K$.
For $N\in\mathbb N$ let $T_N=(\{x\}\cup\{u_n:n\ge N\})\setminus\{0\}$. This set is closed in the subspace topology and
few, so it is closed in $W$. The sets $T_N$ decrease, and each of them meets $K$. Since $K$ is compact, there is a point
$y\in K$ that belongs to all $T_N$. It is not $x$, and so $y=u_n$ for infinitely many $n$. Then $x=y$, a contradiction. $\blacksquare$
