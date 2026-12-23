---
name: Graph with metric edges
aliases: [linked set]
topics: [basics, connectedness]
summary: A space in which some pairs of points are joined by copies of a metric space with two marked points.
---
## Definition

Let $X$ be a space. An *edge* on $X$ is a triple $i=(a,b,n)$ with $a,b\in X$, $a\ne b$ and $n\in\mathbb N$. The point $a$ is the *first end* of $i$ and $b$ is its *second end*. Let $E$ be a set of edges, and let $K$ be a metric space with metric $d$ and two different marked points $p$ and $q$.

The **graph** $G_E(X;K)$ consists of the points of $X$, called *vertices*, and the *inner points* $(i,z)$ with $i\in E$ and $z\in K\setminus\{p,q\}$. If $a$ and $b$ are the ends of $i$, we also write $(i,p)=a$ and $(i,q)=b$. So every edge $i$ gives a copy $K_i=\{(i,z):z\in K\}$ of $K$.

For $U\subseteq X$ and $\varepsilon>0$ the *tube* $T(U,\varepsilon)$ consists of the vertices in $U$ and of the inner points $(i,z)$ such that

- both ends of $i$ lie in $U$, or
- the first end of $i$ lies in $U$ and $d(z,p)<\varepsilon$, or
- the second end of $i$ lies in $U$ and $d(z,q)<\varepsilon$.

A set $W\subseteq G_E(X;K)$ is open if $\{z\in K\setminus\{p,q\}:(i,z)\in W\}$ is open for every $i\in E$, and every vertex $x\in W$ has an open neighbourhood $U$ in $X$ with $T(U,\varepsilon)\subseteq W$ for some $\varepsilon>0$. Since $T(U\cap V,\min(\varepsilon,\delta))\subseteq T(U,\varepsilon)\cap T(V,\delta)$, this is a topology. The balls around $p$ and $q$ form neighbourhood bases, so the topology depends only on the topology of $K$ and on the points $p$ and $q$.

## Basic properties

- If $U$ is open in $X$, then $T(U,\varepsilon)$ is open. So the tubes over open sets $U\ni x$ form a neighbourhood base at the vertex $x$.
- The set of vertices is closed, and its subspace topology is that of $X$, since $T(U,\varepsilon)\cap X=U$.
- The inner points of an edge form an open set homeomorphic to $K\setminus\{p,q\}$.
- For every edge $i$ the map $z\mapsto(i,z)$ from $K$ to $G_E(X;K)$ is continuous. If both ends of $i$ lie in $U$, then $K_i\subseteq T(U,\varepsilon)$ for every $\varepsilon>0$.

## Linked sets

Two points of $X$ are *adjacent* if they are the ends of an edge in $E$. A set $V\subseteq X$ is *linked from* a point $x\in V$ if $V\subseteq C$ for every set $C\subseteq X$ with the following properties.

1. $x\in C$.
2. If $a,b\in V$ are adjacent, then $a\in C$ if and only if $b\in C$.
3. If $(u_n)$ is a sequence in $V$ that converges to a point $c\in V$, and $u_n$ and $u_{n+1}$ are adjacent for every $n$, then $u_0\in C$ if and only if $c\in C$.

Suppose that every neighbourhood of a point $x$ of $X$ contains an open set $V\ni x$ that is linked from $x$. If $K$ is connected and locally connected, then the graph is [locally connected](../theorems/metric-edge-graph-locally-connected.md). If $K$ is path connected and locally path connected and $X$ is linked from one of its points, then the graph is [path connected and locally path connected](../theorems/metric-edge-graph-paths.md).
