---
value: true
status: lean
lean: instance
---
Let $V$ be the [open neighbourhood](locally-connected.md) constructed
inside a given open set $U$ about $x$. Let $E$ be the union of all
blocks meeting $V$.

A block disjoint from $V$ contains at most two points of $E$, its
own parent and possibly the parent of $x$. Indeed, a child in this
block can belong to another block only as its parent. A block
meeting $V$ whose parent is outside $V$ must contain $x$ as a child.
Thus every block meeting the complement of $E$ has all but finitely
many children in that complement, so $E$ is closed.

For $y\notin V$, at least one of $B(y,0)$ and $B(y,1)$ misses $V$,
since $x$ can be a child in at most one. Every neighbourhood of $y$
therefore contains a point outside $E$. It follows that
$\operatorname{int}\overline V\subseteq\operatorname{int}E\subseteq V$,
so $V$ is regular open. $\blacksquare$
