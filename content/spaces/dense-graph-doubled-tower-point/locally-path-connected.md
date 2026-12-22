---
value: true
status: lean
lean: TopologyByExample.DoubledTowerPoint.graph_paths
lean_proof: "TopologyByExample.DoubledTowerPoint.graph_paths.2"
---
Let $S$ consist of the points $(n,l)$ and $(\infty,l)$ of $X$ with $n\in\mathbb N$ and $l\in\{0,1\}$. This set is countable,
and it contains all points of $X$ except the indices. For an index $\alpha$ there is a
[sequence of natural numbers](../franklin-rajagopalan-space/results/indices-limits-of-naturals.md) $n_k$ that converges to
$\alpha$ in the Franklin–Rajagopalan space, and hence in its one-point compactification. The preimages of its open neighbourhoods there form a neighbourhood base at $\alpha$ in $X$, so $(n_k,0)\to\alpha$ in $X$. Thus $S$ contains, for each point of $X$, a sequence converging to
this point. By the [theorem on paths in such graphs](../../theorems/dense-graph-sequentially-dense-paths.md), the space $G(X)$ is locally path connected. $\blacksquare$
