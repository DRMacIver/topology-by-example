---
name: Graphs with metric edges of the second category
kind: general
concerns:
  properties: [second-category]
status: lean
lean: TopologyByExample.MetricGraph.not_meagre
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $E$ is not empty, and that $K\setminus\{p,q\}$ is a nonempty [Baire space](../properties/baire.md). Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) is [not meagre in itself](../properties/second-category.md).

## Proof

Let $i\in E$. The inner points of $i$ form an open subspace of $G$ homeomorphic to $K\setminus\{p,q\}$. If $G$ were a countable union of nowhere dense sets, then their traces on this open subspace would be nowhere dense in it. But a nonempty Baire space is not a countable union of nowhere dense sets. $\blacksquare$
