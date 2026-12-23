---
name: Unbounded functions on graphs with metric edges
kind: general
concerns:
  properties: [pseudocompact]
status: lean
lean: TopologyByExample.MetricGraph.not_pseudocompactSpace
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $K$ has a point different from $p$ and $q$. Let $i_0,i_1,\dots$ be different edges in $E$ such that every point of $X$ has a neighbourhood that contains both ends of $i_n$ for no $n$. Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) is not [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $z_0\in K\setminus\{p,q\}$, let $m(z)=\min(d(z,p),d(z,q))$ and $r=\frac12m(z_0)$. Put $f(i_n,z)=n\max(0,m(z)-r)$ for the inner points of the edges $i_n$, and $f=0$ at all other points of $G$. The function $f$ is continuous on the inner points. Let $x$ be a vertex, and let $U$ be an open neighbourhood of $x$ that contains both ends of $i_n$ for no $n$. Then $f$ vanishes on $T(U,r)$, since an inner point $(i_n,z)$ in this tube satisfies $m(z)<r$. So $f$ is continuous. It is unbounded, because $f(i_n,z_0)=nr$. $\blacksquare$
