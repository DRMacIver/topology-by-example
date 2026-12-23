---
name: Paths in a graph on a sequentially dense countable set
kind: general
status: lean
lean: TopologyByExample.DenseGraph.paths_of_seqClosure
concerns:
  operators: [dense-graph]
  properties: [path-connected, locally-path-connected]
---
## Statement

Let $X$ be a nonempty space with a countable subset that contains, for each point $x$ of $X$, a
sequence converging to $x$. Then the [graph on a dense set](../operators/dense-graph.md) $G(X)$ is
[path connected](../properties/path-connected.md) and
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $S$ be the countable set chosen in the definition of $G(X)$. It contains, for each point $x$ of $X$, a sequence converging to $x$. Let
$U$ be a nonempty open subset of $X$ and let $T$ be a tube over $U$. We show that $T$ is path connected.

Two distinct points of $S\cap U$ are the ends of an edge, which is contained in $T$. So they are joined
by a path in $T$. A point of $T$ in the interior of an edge is joined within $T$ to an end of this edge in $U$.
Let $x\in U$ be any vertex. There is a sequence $(s_n)$ in $S$ that converges to $x$, and we
may assume that all its terms are in $U$. On each interval $[n,n+1]$ follow an edge from $s_n$ to $s_{n+1}$, or
stay at $s_n$ if $s_{n+1}=s_n$. Every tube about $x$ contains both ends of
all but finitely many of these edges, and so it contains these edges entirely. Hence the path converges
to $x$ at infinity. Reparametrising the ray and adding its limit joins $s_0$ to $x$ in $T$.

So $T$ is path connected. The tubes form neighbourhood bases at the vertices, and points in the interior of an edge have
neighbourhoods homeomorphic to intervals. So $G(X)$ is locally path connected. The space
$G(X)$ is also [connected](dense-graph-connected.md), so it is path connected. $\blacksquare$
