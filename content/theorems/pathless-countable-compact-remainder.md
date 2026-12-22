---
name: Adding a subspace with only countable compact subsets to a union of closed pathless sets
kind: general
status: lean
lean: TopologyByExample.BernsteinGraph.pathless_of_countable_compact
concerns:
  properties: [metrizable, totally-path-disconnected, compact, countable]
---
## Statement

Let $D_n$ be a sequence of closed
[totally path disconnected](../properties/totally-path-disconnected.md)
subspaces of a metric space $M$. Let $H\subseteq M$ be such that every
compact subset of $H$ is countable. Then
$H\cup\bigcup_n D_n$ is totally path disconnected.

## Proof

Suppose a nonconstant path has image $P$ in this union. The space $P$
is compact and connected and has no isolated points, since a singleton
would then be a nonempty proper clopen set. It is locally path connected
by the [quotient map argument for path images](pathless-of-countable-closed-cover.md).

The closed set $P\cap D_n$ has empty interior in $P$. Otherwise it
would contain a nonempty open path connected subset of $P$. This subset
would be a singleton by total path disconnectedness of $D_n$.

By the Baire category theorem the set $P\setminus\bigcup_n D_n$ is a
dense $G_\delta$ in $P$. It has no isolated points by density and is
[completely metrizable](g-delta-completely-metrizable.md).
It therefore [contains a compact copy of Cantor space](perfect-complete-metric-cantor-injection.md).
This gives an uncountable compact subset of $H$, a contradiction.
$\blacksquare$
