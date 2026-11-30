---
name: A conditionally complete linearly ordered space whose closed intervals have countable order-dense subsets is path connected
kind: general
status: lean
lean: TopologyByExample.pathPreconnectedSpace_of_countable_dense
concerns:
  properties: [path-connected, linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$ in which every nonempty subset with an upper
bound has a least upper bound, and every nonempty subset with a lower bound has a greatest lower
bound. Suppose that for all $a, b \in X$ there is a countable set $D \subseteq X$ such that whenever
$a \le x < y \le b$ some element of $D$ lies strictly between $x$ and $y$. Then $X$ is
[path connected](../properties/path-connected.md).

## Proof

Let $x, y \in X$; exchanging their roles if necessary, $x \le y$. If $x = y$, the constant path joins
them. Otherwise, by the hypothesis for $a = x$ and $b = y$, the interval $[x, y]$ is
[homeomorphic to $[0, 1]$](countable-dense-interval-arc.md), so it is path connected, and a path in
$[x, y]$ from $x$ to $y$ is a path in $X$. $\blacksquare$
