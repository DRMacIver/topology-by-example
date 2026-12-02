---
value: false
status: lean
lean: TopologyByExample.DuncanSpace.not_zeroDimensionalSpace
---
We show that $X$ is not zero-dimensional. Let $z$ be the point with
$z_i=(i+1)^2$; it has [density zero](results/quadratic-density-zero.md). Since
$|\delta(x)-\delta(y)|\le d(x,y)$, the function $\delta$ is continuous, so
$U=\{x:\delta(x)<1\}$ is an open set containing $z$.

Suppose that $X$ is zero-dimensional. Then there is a set $V$ that is both open
and closed with $z\in V\subseteq U$. Being nonempty, $V$
[contains a point of density one](results/clopen-density-one.md), which does not
lie in $U$. This is a contradiction. $\blacksquare$
