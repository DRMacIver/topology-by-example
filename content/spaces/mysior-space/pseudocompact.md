---
value: false
status: lean
lean: TopologyByExample.Mysior.not_pseudocompactSpace
---
Let $D = \{(-n, 1) : n \in \mathbb{N}\}$, an infinite set of points off the base line,
each isolated. We show that $D$ is closed, by showing that every point outside $D$ has a
neighbourhood meeting $D$ in a finite set; finite sets are closed, the space being
[T₁](t1.md), so that point is not in $\overline{D}$. A point off the base line is
isolated. A point $(x, 0)$ has the neighbourhood $W_x$, which contains at most two
points of height $1$, namely $(x, 1)$ and $(x + 1, 1)$. The point $\infty$ has the
neighbourhood $T_0$, which contains no point $(-n, 1)$, since $-n \le 0$.

So $D$ is an infinite closed set of isolated points, and $X$ is not pseudocompact, by
the theorem that
[a space with an infinite closed set of isolated points is not pseudocompact](../../theorems/closed-discrete-isolated-not-pseudocompact.md).
$\blacksquare$
