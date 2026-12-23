---
name: Meagre graphs with any number of metric edges
kind: general
concerns:
  properties: [second-category]
status: lean
lean: TopologyByExample.MetricGraph.meagre_of_dense
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $K$ is connected and [meagre in itself](../properties/second-category.md), and that the ends of the edges in $E$ are dense in $X$. Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) is meagre in itself.

## Proof

*The vertices.* The set $X$ is closed in $G$. We show that it has empty interior. A nonempty open subset of $G$ that contains a vertex contains a tube $T(U,\varepsilon)$ with $U$ open and nonempty. The set $U$ contains an end of an edge $i\in E$, say the first end. As $K$ is connected and has more than one point, $\{p\}$ is not open in $K$, and so every ball around $p$ of radius at most $d(p,q)$ contains a point different from $p$ and $q$. So there is a point $z\ne p,q$ with $d(z,p)<\varepsilon$, and $(i,z)$ is an inner point in $T(U,\varepsilon)$. For the second end we use $q$ in the same way. So $X$ is nowhere dense in $G$.

*The edges.* The open subspace $K\setminus\{p,q\}$ of $K$ is the union of sets $N_0,N_1,\dots$ that are nowhere dense in it. For $n\in\mathbb N$ let $M_n$ be the set of all inner points $(i,z)$ with $i\in E$ and $z\in N_n$. The inner points of different edges form disjoint open sets, and each of these sets is homeomorphic to $K\setminus\{p,q\}$. So $M_n$ is nowhere dense in the open set $G\setminus X$, and hence it is nowhere dense in $G$. The sets $M_n$ cover $G\setminus X$. $\blacksquare$
