---
name: Graphs with metric edges without paths
kind: general
concerns:
  properties: [totally-path-disconnected]
status: lean
lean: TopologyByExample.MetricGraph.totallyPathDisconnectedSpace
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $K$ is [totally path disconnected](../properties/totally-path-disconnected.md) and that $X$ is [totally disconnected](../properties/totally-disconnected.md). If the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) is [Hausdorff](../properties/t2.md), then it is totally path disconnected.

## Proof

Let $\gamma\colon[0,1]\to G$ be a path. Suppose first that $\gamma(s)$ is an inner point of an edge $i$ for some $s$. The set $\gamma^{-1}(\gamma(s))$ is closed. We show that it is open. Let $\gamma(t)=\gamma(s)$. The inner points of $i$ form an open set, so $t$ has a neighbourhood $J$ that is an interval and that $\gamma$ maps into this set. The set is homeomorphic to $K\setminus\{p,q\}$, which is totally path disconnected. So $\gamma$ is constant on $J$. As $[0,1]$ is connected, $\gamma$ is constant.

Otherwise $\gamma$ takes values in $X$ only. Its image is connected, and so it has only one point. $\blacksquare$
