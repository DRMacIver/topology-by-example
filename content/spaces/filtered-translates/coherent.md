---
value: true
status: lean
lean: TopologyByExample.FilteredTranslates.coherent
---
Let $K,H$ be compact subsets of $X$. We show that $K\cap H$ is compact.

Above some bound $b\ge 0$, only finitely many fractional parts occur
among the points of $K$. Otherwise choose points of $K$ successively,
each more than one unit above its predecessor and with a nonzero
fractional part distinct from all the preceding ones. Every subset of
these points is ordinarily closed by the spacing. It is also closed in
$X$, since each [translate sequence](index.md) meets it at most once
and it misses the natural numbers. This contradicts compactness of $K$.

On the [closed half-line](t1.md) $(-\infty,b]$ the two topologies
coincide, since each ordinarily closed subset is closed in $X$.
The traces there of $K$ and $H$ are therefore compact in the usual
Hausdorff topology, so their intersection is compact.

For $0<c<1$, every subset of $c+\mathbb N$ is compact in $X$.
Indeed $c+n$ converges to each $c+k$ with $k\in\mathbb N$, since
its tail starting at $k$ is the translate sequence for $c+k$.
A cover member containing any point of the subset covers all but
finitely many of its points. Moreover $K\cap H\cap\mathbb N$ is
compact. If it contains $0$ this follows from $n\to 0$, and if
either compact set misses $0$ its [trace on $\mathbb N$ is
finite](k2-space.md).

Thus $K\cap H$ is the union of its compact trace on $(-\infty,b]$,
its compact trace on $\mathbb N$, and its compact traces on the
finitely many remaining translates $c+\mathbb N$ needed above $b$.
$\blacksquare$
