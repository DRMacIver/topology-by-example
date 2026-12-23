---
name: Winning strategies in graphs on dense sets
kind: general
status: lean
lean: TopologyByExample.isWinningPoint_graphs
concerns:
  operators: [dense-graph, bernstein-graph, pathless-graph]
  properties: [frechet-urysohn]
---
## Statement

Suppose that the first player has a [winning strategy](winning-strategy-frechet-urysohn.md) at every point of $X$. Then the first player has a winning strategy at every point of the [graph on a dense set](../operators/dense-graph.md) $G(X)$, of the [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ and of the [graph with pathless edges](../operators/pathless-graph.md) $P_G(X)$. So these three spaces are Fréchet–Urysohn.

## Proof

The interior of every edge is open and metrizable. So every point $z$ of an edge has a neighbourhood base $B_0\supseteq B_1\supseteq\cdots$ in the graph. The first player wins at $z$ by choosing $B_n$ in round $n$: if $z_n\in B_n$ for all $n$, then $(z_n)$ converges to $z$.

Let $x\in X$ be a vertex, and let $\sigma$ be a winning strategy at $x$ in $X$. For a finite sequence $s$ of points of $X$ let $\tau(s)$ be the intersection of the sets $\sigma(s')$ over all subsequences $s'$ of $s$. This is a finite intersection, so $\tau(s)$ is a neighbourhood of $x$. It has the following property.

(∗) Let $(c_n)$ be a sequence in $X$, and let $s_n$ be finite sequences such that $(c_0,\dots,c_{n-1})$ is a subsequence of $s_n$ and $c_n\in\tau(s_n)$ for all $n$. Then $c_n\in\sigma(c_0,\dots,c_{n-1})$ for all $n$, and so $(c_n)$ converges to $x$.

In each of the three graphs there is a height function on the edges, such that the following tubes $T(U,r)$, with $U$ an open neighbourhood of $x$ and $r>0$, form a neighbourhood base at $x$. The tube $T(U,r)$ consists of the vertices in $U$, of the edges with both ends in $U$, of the points of height less than $-r$ on edges with initial vertex in $U$, and of the points of height greater than $r$ on edges with terminal vertex in $U$. In $G(X)$ the height is the coordinate $t$, in $G_B(X)$ it is the horizontal coordinate, and for $P_G(X)$ see the [heights on pathless edges](pathless-graph-height.md).

The first player now plays as follows in the graph. Suppose that the points $z_0,\dots,z_{n-1}$ have been chosen. Let $s_n$ be the sequence of their ends, in this order, where a point of an edge contributes the initial and the terminal vertex of the edge, and a vertex contributes itself twice. The first player chooses the tube $T(U_n,n+1)$, where $U_n$ is the interior of $\tau(s_n)$.

Let $z_n\in T(U_n,n+1)$ for all $n$. By the definition of the tube, there are ends $c_n$ and $d_n$ of $z_n$ in $U_n$ with the following property: if $c_n,d_n\in U$ and $r\le n+1$, then $z_n\in T(U,r)$. If both ends of $z_n$ lie in $U_n$, take $c_n$ and $d_n$ to be these two ends. If only one of them does, let $c_n=d_n$ be this end. Then $(c_0,\dots,c_{n-1})$ and $(d_0,\dots,d_{n-1})$ are subsequences of $s_n$. By (∗) both sequences $(c_n)$ and $(d_n)$ converge to $x$.

Let $T(U,r)$ be a basic neighbourhood of $x$ in the graph. For all sufficiently large $n$ we have $c_n,d_n\in U$ and $r\le n+1$, and so $z_n\in T(U,r)$. Hence $(z_n)$ converges to $x$.

The last statement follows, because [spaces with winning strategies at all points are Fréchet–Urysohn](winning-strategy-frechet-urysohn.md). $\blacksquare$
