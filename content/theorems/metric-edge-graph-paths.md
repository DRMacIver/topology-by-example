---
name: Paths in graphs with metric edges
kind: general
concerns:
  properties: [path-connected, locally-path-connected]
status: lean
lean: TopologyByExample.MetricGraph.paths
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $K$ is [path connected](../properties/path-connected.md) and [locally path connected](../properties/locally-path-connected.md). Suppose that $X$ is [linked](../glossary/metric-edge-graph.md) from one of its points, and that every neighbourhood of a point $x\in X$ contains an open set $V\ni x$ that is linked from $x$. Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) is path connected and locally path connected.

## Proof

We first show the following claim. *Let $V\subseteq X$ be linked from $x$, and let $\varepsilon>0$. Then there is a $\delta>0$ such that every point of $T(V,\delta)$ is joined to $x$ by a path in $T(V,\varepsilon)$.*

Let $C$ be the set of all $c\in V$ that are joined to $x$ by a path in $T(V,\varepsilon)$. Let $a,b\in V$ be adjacent, by an edge $i$. A path from $p$ to $q$ in $K$ gives a path from $a$ to $b$ or from $b$ to $a$ in $K_i$, and $K_i\subseteq T(U,\eta)$ for every set $U$ that contains $a$ and $b$ and every $\eta>0$. In particular $a\in C$ if and only if $b\in C$. Let $(u_n)$ be a sequence in $V$ that converges to $c\in V$, with $u_n$ and $u_{n+1}$ adjacent for every $n$. Join $u_n$ to $u_{n+1}$ by a path $\gamma_n$ of this kind, and run through $\gamma_n$ in the time interval $[1-2^{-n},1-2^{-n-1}]$. Let $U$ be an open neighbourhood of $c$ and $\eta>0$. For all large $n$ the points $u_n$ and $u_{n+1}$ lie in $U$, and so $\gamma_n$ runs in $T(U,\eta)$. Hence the paths fit together to a path from $u_0$ to $c$ in $T(V,\varepsilon)$, and $u_0\in C$ if and only if $c\in C$. As $V$ is linked from $x$, we get $C=V$.

As $K$ is locally path connected, there is a $\delta>0$ such that every point $z$ with $d(z,p)<\delta$ is joined to $p$ by a path in $\{z':d(z',p)<\varepsilon\}\setminus\{q\}$, and the same holds with $p$ and $q$ exchanged. Let $(i,z)$ be an inner point in $T(V,\delta)$. If both ends of $i$ lie in $V$, then a path in $K_i$ joins $(i,z)$ to an end. If only one end lies in $V$, then the point is joined to this end by a path in $T(V,\varepsilon)$, by the choice of $\delta$. This proves the claim.

*Path connectedness.* Every point of $G$ lies in $T(X,\delta)$ for every $\delta>0$. So the claim with $V=X$ shows that all points of $G$ are joined by paths to one vertex.

*Local path connectedness.* The inner points of an edge form an open subspace homeomorphic to the open subspace $K\setminus\{p,q\}$ of $K$, which is locally path connected. Let $W$ be a neighbourhood of a vertex $x$. There are an open set $V\ni x$, linked from $x$, and an $\varepsilon>0$ with $T(V,\varepsilon)\subseteq W$. By the claim the points joined to $x$ by a path in $W$ include a neighbourhood $T(V,\delta)$ of $x$. $\blacksquare$
