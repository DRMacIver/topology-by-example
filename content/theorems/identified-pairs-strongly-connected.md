---
name: Strongly connected spaces with identified pairs of points
kind: general
concerns:
  properties: [strongly-connected]
status: lean
lean: TopologyByExample.PointPairs.Glued.stronglyConnectedSpace
---
## Statement

Let $L$ be a space, and let $(x_i,y_i)$ for $i\in I$ be pairs of points of $L$ such that all these points are different. Let $K_0\subseteq K_1\subseteq\cdots$ be connected or empty subsets of $L$ that contain no point $x_i$ or $y_i$ and whose union is dense in $L$. Suppose that for every $n$ every point $s\in K_n$ has a neighbourhood $N$ in $L$ with the following property. If $t\in K_n\cap N$, and if $U$ and $V$ are open sets with $s\in U$ and $t\in V$, then there is some $i\in I$ with $x_i\in U$ and $y_i\in V$.

Then the space $X$ that arises from $L$ by [identifying the points of the pairs](../glossary/identified-pairs-of-points.md) is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $f$ be a continuous real function on $X$. The points of $K_n$ belong to no pair, so we regard them as points of $X$. We first show that $f$ is constant on $K_n$.

Let $s\in K_n$, let $N$ be a neighbourhood of $s$ as in the assumption, and let $t\in K_n\cap N$. Suppose that $f(s)\ne f(t)$. There are open sets $A,B\subseteq\mathbb R$ with disjoint closures such that $f(s)\in A$ and $f(t)\in B$. By the definition of the topology of $X$ there are open sets $U,V\subseteq L$ with $s\in U$ and $t\in V$ such that $f(U^\circ)\subseteq A$ and $f(V^\circ)\subseteq B$. We choose $i\in I$ with $x_i\in U$ and $y_i\in V$. Let $p\in X$ be the point given by this pair. The points that belong to no pair are dense in $L$, since they include the sets $K_n$. So [$p$ belongs to the closures of $U^\circ$ and $V^\circ$](../glossary/identified-pairs-of-points.md). Hence $f(p)\in\overline A\cap\overline B$, a contradiction.

So $f$ is locally constant on $K_n$. As $K_n$ is connected or empty, $f$ is constant on $K_n$. Since the sets $K_n$ increase with $n$, the function $f$ is constant on their union. This union is dense in $X$, because every nonempty basic open set $W^\circ$ is given by a nonempty open set $W\subseteq L$, and $W$ meets the union. So $f$ is constant. $\blacksquare$
