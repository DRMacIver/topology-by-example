---
name: Graphs with uncountably many metric edges have no countable dispersion set
kind: general
concerns:
  properties: [has-countable-dispersion-set]
status: lean
lean: TopologyByExample.MetricGraph.not_hasCountableDispersionSet
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $K$ is connected and [locally connected](../properties/locally-connected.md), and that $E$ is uncountable. Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) has no [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $F\subseteq G$ be countable. The sets of inner points of different edges are disjoint. So there is an edge $i\in E$ without inner points in $F$. There is a point $z\in K\setminus\{p,q\}$, since a metric space with exactly two points is not connected. Let $Z$ be the component of $z$ in $K\setminus\{p,q\}$. This is an open subset of the locally connected space $K$. As $K$ is connected and has more than one point, $\{z\}$ is not open in $K$, and so $Z\ne\{z\}$. The set of all $(i,y)$ with $y\in Z$ is a connected subset of $G\setminus F$ with more than one point. So $G\setminus F$ is not totally disconnected. $\blacksquare$
