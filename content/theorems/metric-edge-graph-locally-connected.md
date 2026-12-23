---
name: Locally connected graphs with metric edges
kind: general
concerns:
  properties: [locally-connected]
status: lean
lean: TopologyByExample.MetricGraph.locallyConnectedSpace
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $K$ is connected and [locally connected](../properties/locally-connected.md), and that every neighbourhood of a point $x\in X$ contains an open set $V\ni x$ that is [linked](../glossary/metric-edge-graph.md) from $x$. Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) is locally connected.

## Proof

The inner points of an edge form an open subspace homeomorphic to the open subspace $K\setminus\{p,q\}$ of $K$, which is locally connected. Let $W$ be a neighbourhood of a vertex $x$. There are an open set $V\ni x$, linked from $x$, and an $\varepsilon>0$ with $T(V,\varepsilon)\subseteq W$. Let $Z$ be the component of $x$ in $T(V,\varepsilon)$. We show that $Z$ is a neighbourhood of $x$.

Let $C=Z\cap V$. If $a,b\in V$ are adjacent, by an edge $i$, then $K_i$ is a connected subset of $T(V,\varepsilon)$ that contains $a$ and $b$. So $a\in C$ if and only if $b\in C$. Let $(u_n)$ be a sequence in $V$ that converges to $c\in V$, with $u_n$ and $u_{n+1}$ joined by an edge $i_n$ for every $n$. The union $M$ of the sets $K_{i_n}$ is connected, since consecutive sets have a common point, and it is contained in $T(V,\varepsilon)$. Since $c\in\overline M$, the set $M\cup\{c\}$ is also connected. So $u_0\in C$ if and only if $c\in C$. As $V$ is linked from $x$, we get $V\subseteq Z$.

As $K$ is locally connected, there is a $\delta>0$ such that every point $z$ with $d(z,p)<\delta$ lies in the component of $p$ in $\{z':d(z',p)<\varepsilon\}\setminus\{q\}$, and the same holds with $p$ and $q$ exchanged. Let $(i,z)$ be an inner point in $T(V,\delta)$. If both ends of $i$ lie in $V$, then $K_i\subseteq T(V,\varepsilon)$ is connected and meets $V\subseteq Z$. If only one end lies in $V$, then by the choice of $\delta$ a connected subset of $T(V,\varepsilon)$ contains this end and $(i,z)$. So $T(V,\delta)\subseteq Z$. $\blacksquare$
