---
name: Connected order topologies have no jumps or bounded gaps
kind: general
status: lean
lean: TopologyByExample.BookOrderTopology.connected_order_conditions
references:
  - {source: steen-seebach-2e, locator: 'Example 39, item 8, pp. 67–68'}
---
## Statement

Let $X$ be a linearly ordered set with its order topology. If $X$ is
connected, then the order is dense, every nonempty subset bounded above
has a least upper bound, and every nonempty subset bounded below has a
greatest lower bound.

## Proof

If $a<b$ are consecutive points, the disjoint nonempty open rays
$\{x:x<b\}$ and $\{x:x>a\}$ cover $X$, contradicting connectedness.
Thus the order is dense.

Let $S$ be nonempty and bounded above, and let $U$ be its set of upper
bounds. It is closed, being the intersection of the closed rays
$[s,\infty)$ for $s\in S$. Suppose $U$ has no least element. For each
$u\in U$, choose $v\in U$ with $v<u$. Then $(v,\infty)$ is a neighbourhood
of $u$ contained in $U$, so $U$ is also open. Since $U$ is nonempty,
connectedness forces $U=X$. Choose $s\in S$. It is now an upper bound of
$S$, and every upper bound is at least $s$, making $s$ the least upper
bound after all. This contradiction proves the supremum assertion.
Reversing the order gives the infimum assertion. $\blacksquare$
