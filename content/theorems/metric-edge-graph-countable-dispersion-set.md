---
name: Countable dispersion sets of graphs with metric edges
kind: general
concerns:
  properties: [has-countable-dispersion-set]
status: lean
lean: TopologyByExample.MetricGraph.hasCountableDispersionSet
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $X$ is a [totally disconnected](../properties/totally-disconnected.md) $T_1$ space, that $E$ is countable, and that $K$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md). Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) has a countable dispersion set.

## Proof

Let $F$ be a countable subset of $K$ with totally disconnected complement. Let $D\subseteq G$ consist of the ends of all edges in $E$ and of the inner points $(i,z)$ with $z\in F$. This set is countable. Let $C$ be a connected subset of $G\setminus D$.

Suppose that $C$ contains an inner point of an edge $i$ with ends $a$ and $b$. The copy $K_i$ of $K$ is closed in $G$. Indeed, a vertex $x\ne a,b$ has the neighbourhood $T(X\setminus\{a,b\},1)$, which contains no point of $K_i\setminus\{a,b\}$ because neither end of $i$ is in $X\setminus\{a,b\}$. The inner points of every other edge form an open set that is disjoint from $K_i$. The ends $a$ and $b$ belong to $D$. So the inner points of $i$ form a relatively clopen subset of $G\setminus D$, and $C$ consists of inner points of $i$. It corresponds to a connected subset of $K\setminus F$ and has only one point.

Otherwise $C\subseteq X$, and $C$ has at most one point because $X$ is totally disconnected. $\blacksquare$
