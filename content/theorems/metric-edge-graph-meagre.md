---
name: Meagre graphs with metric edges
kind: general
concerns:
  properties: [second-category]
status: lean
lean: TopologyByExample.MetricGraph.meagre
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $K$ is connected and [meagre in itself](../properties/second-category.md), that $E$ is countable, and that the ends of the edges in $E$ are dense in $X$. Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) is meagre in itself.

## Proof

*The vertices.* The set $X$ is closed in $G$. We show that it has empty interior. A nonempty open subset of $G$ that contains a vertex contains a tube $T(U,\varepsilon)$ with $U$ open and nonempty. The set $U$ contains an end of an edge $i\in E$, say the first end. As $K$ is connected and has more than one point, $\{p\}$ is not open in $K$. So there is a point $z\ne p,q$ with $d(z,p)<\varepsilon$, and $(i,z)$ is an inner point in $T(U,\varepsilon)$. For the second end we use $q$ in the same way. So $X$ is nowhere dense in $G$.

*The edges.* The open subspace $K\setminus\{p,q\}$ of $K$ is meagre in itself. The inner points of an edge form a subspace of $G$ homeomorphic to it, and a set that is nowhere dense in a subspace is nowhere dense in the whole space. So each of the countably many edges contributes a meagre set. $\blacksquare$
