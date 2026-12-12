---
value: true
status: lean
lean: instance
references:
  - {source: van-mill-1983-translations, locator: "§3.4, connectedness argument"}
---
In fact, removing fewer than $\mathfrak c$ points from $H$ leaves a connected,
locally connected space. Write $S$ for the remainder and $X \times X$ for the
ambient group. Since $H$ meets every uncountable closed set in $\mathfrak c$
points, $S$ still meets each such set.

Every nonempty open set in $X$ is uncountable. Indeed, distances from the centre
of a sufficiently small ball in that set take all values in a nondegenerate
interval, by connectedness of $X$. Hence every nonempty open set in the square
is uncountable. As open sets in a metric space are countable unions of closed
sets, $S$ is dense in the square.

Let $W=U\times V$ be an open rectangle with both factors connected. Suppose
$W\cap S$ has a separation. Write the two parts as traces of open subsets
$A,B$ of $W$. Density makes $A$ and $B$ disjoint. The remainder
$D=W\setminus(A\cup B)$ is a countable union of closed subsets of the square
and misses $S$, so it is countable.

Choose $u$ in the first projection of $A$ outside the first projection of $D$,
and $v$ in the second projection of $B$ outside the second projection of $D$.
This is possible because the projections of $A$ and $B$ are nonempty and open.
The two sets $\{u\}\times V$ and $U\times\{v\}$ are connected and intersect.
Their union lies in $A\cup B$ and meets both parts, a contradiction.

Taking the whole square gives connectedness of $S$. Since $X$ is locally
connected, such rectangles form a base, and their traces form a base of
connected open sets in $S$. Take $S=H$ for the assertion. $\blacksquare$
