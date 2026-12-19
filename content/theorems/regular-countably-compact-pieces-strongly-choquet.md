---
name: A strong Choquet strategy from countably compact pieces
kind: general
concerns:
  properties: [regular, countably-compact, strongly-choquet]
status: lean
lean: TopologyByExample.StronglyChoquetSpace.of_countablyCompact_pieces
---
## Statement

Let $X$ be [regular](../properties/regular.md). Suppose that every
nonempty closed subset has a nonempty relatively open part contained
in some [countably compact](../properties/countably-compact.md)
subset of $X$. Then $X$ is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

Use the neighbourhood formulation of the strong Choquet game.

Use the [ordinal rank](relative-piece-rank.md) for the family of
countably compact subsets. At a move $x_n,U_n$, reply with a closed
neighbourhood $V_n$ of $x_n$ contained in $U_n\cap W_{x_n}$.

Choose an inning $m$ at which the marked points attain their minimum
rank. Every later mark lies in $W_{x_m}$ and hence in $K_{x_m}$.
This tail has a cluster point there. Indeed, the closures of its
successive tails in $K_{x_m}$ form a decreasing sequence of
nonempty closed sets and so have nonempty intersection by countable
compactness. The cluster point belongs to every $V_n$ since each
$V_n$ is closed and contains a tail. It thus belongs to every
$U_n$. $\blacksquare$
