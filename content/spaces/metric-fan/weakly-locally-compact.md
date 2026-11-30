---
value: false
status: lean
lean: TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
---
We show that no neighbourhood of the vertex is compact. Let $K$ be a neighbourhood
of $v$; it contains the points of $X$ within some distance $\varepsilon > 0$ of
$v$. Choose $m$ with $1/m < \varepsilon$. Every point $p_{m,n}$ is within $1/m$ of
$v$ in each coordinate, so the whole spine $S_m$ lies in $K$.

Suppose that $K$ is compact. Then $K$ is a compact subset of the plane, hence
closed in the plane. The points $p_{m,n} \in K$ converge in the plane to
$(1/m, 0)$ as $n \to \infty$, so $(1/m, 0) \in K \subseteq X$. But
$(1/m, 0) \ne v$, and every point $p_{k,l}$ has a nonzero second coordinate, so
$(1/m, 0) \notin X$. This contradiction shows that $K$ is not compact.
$\blacksquare$
