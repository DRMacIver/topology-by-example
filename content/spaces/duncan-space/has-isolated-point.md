---
value: false
status: lean
lean: TopologyByExample.DuncanSpace.not_hasIsolatedPoint
---
Let $x \in X$. For each $n \in \mathbb{N}$, let $y^{(n)}$ be the sequence obtained from $x$ by
deleting its $n$-th term $x_n$. Then $y^{(n)}$ is a strictly increasing sequence of positive
integers, differs from $x$ at index $n$ (since $y^{(n)}_n = x_{n+1} > x_n$), agrees with $x$ on
all indices $i < n$, and agrees with $x$ on all values above $x_n$. Hence $y^{(n)}$ has the
[same asymptotic density as $x$](results/finite-changes.md), so $y^{(n)} \in X$ and
$d(x, y^{(n)}) = 1/(n + 1) \to 0$ as $n \to \infty$. Thus $y^{(n)} \to x$ with
$y^{(n)} \ne x$, showing that $x$ is not isolated. $\blacksquare$
