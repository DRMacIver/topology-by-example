---
value: true
status: lean
lean: TopologyByExample.MarkedLine.weak_space
---
Let $K=f(Z)$, where $Z$ is compact Hausdorff and $f:Z\to X$ is
continuous. The trace of $K$ on $Y$ is closed there, since
$f^{-1}(Y)$ is compact Hausdorff and $Y$ is
[weak Hausdorff](../evaluation-glue/weak-hausdorff.md).

Every bounded closed interval on the line is closed in $X$, since
each [marked sequence](index.md) eventually leaves it. The trace of
$K$ on each such interval is therefore compact, hence closed in the
interval. These intervals cover the line by their interiors, so
$K$ has closed trace on the line.

For each $i$, the set consisting of $b_i$ and the points $\pi(i,n)$
for $n\in\mathbb N$ is closed in $X$. Its trace on $Y$ is a closed
singleton, its trace on the line is closed and no sequence with a
different label meets it. The same holds with negative signs. If
$b_i\notin K$, the intersection of either closed set with $K$ is
a compact subset of the integers, hence finite. Thus $X\setminus K$
satisfies both marker conditions at $b_i$. It follows that $K$ is
closed. $\blacksquare$
