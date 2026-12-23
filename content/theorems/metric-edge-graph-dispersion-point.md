---
name: Dispersion points of graphs with metric edges
kind: general
concerns:
  properties: [has-dispersion-point]
status: lean
lean: TopologyByExample.MetricGraph.isTotallyDisconnected_compl
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $X$ is a [totally disconnected](../properties/totally-disconnected.md) $T_1$ space and that $K\setminus\{q\}$ is totally disconnected. Let $y\in X$ be the second end of every edge in $E$, and suppose that the first ends of the edges are isolated points of $X$, different for different edges. Let $G$ be the [graph $G_E(X;K)$](../glossary/metric-edge-graph.md). Then $G\setminus\{y\}$ is totally disconnected.

## Proof

Let $d$ be the metric of $K$. Let $i\in E$ and let $a$ be its first end. The ends of an edge are different, so $a\ne y$. We show that $K_i\setminus\{y\}$ is clopen in $G\setminus\{y\}$. It is the union of the open set of inner points of $i$ and the tube $T(\{a\},1)$, because $i$ is the only edge with the end $a$. So it is open. A vertex $x\ne a,y$ has the neighbourhood $T(X\setminus\{a,y\},1)$, which is disjoint from $K_i$, and the inner points of other edges form open sets. So $K_i$ is closed in $G$.

Let $C$ be a connected subset of $G\setminus\{y\}$. If $C$ meets a set $K_i\setminus\{y\}$, then it is contained in this set. The map $(i,z)\mapsto z$ on $K_i\setminus\{y\}$ is injective and takes values in $K\setminus\{q\}$. It is continuous at the inner points. It is also continuous at $a=(i,p)$, because the open tube $T(\{a\},\varepsilon)$ contains only $a$ and points $(i,z)$ with $d(z,p)<\varepsilon$. So the image of $C$ has at most one point, and so does $C$. If $C$ meets none of these sets, then $C\subseteq X$, and $C$ has at most one point because $X$ is totally disconnected. $\blacksquare$
