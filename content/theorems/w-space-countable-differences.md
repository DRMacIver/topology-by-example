---
name: 'The W game on subspaces with countable coordinate differences'
kind: general
concerns:
  properties: [w-space]
status: lean
lean: TopologyByExample.OrderedCantorPairs.supported_w
---
## Statement

Let $S$ be a subspace of a product $\prod_{i\in I}Y_i$ of
[W-spaces](../properties/w-space.md). Suppose any two points of $S$
differ on at most countably many coordinates. Then $S$ is a W-space.
In particular this holds throughout a $\Sigma$-product and all its
subspaces.

## Proof

Fix the target $x\in S$ and winning neighbourhood strategies in
each coordinate at $x_i$. For each possible response $y\in S$,
give the coordinates where $y$ differs from $x$ distinct
natural number ranks.

At turn $n$ take the coordinates ranked at most $n$ by any earlier
response. For each of these coordinates and each $0\le k\le n$,
consult the local strategy using the last $k$ responses as the
history, projected to that coordinate. Play the intersection of
the inverse images of all the requested neighbourhoods.
Only finitely many conditions occur.

A coordinate never differing from $x_i$ already converges to it.
Otherwise, after some turn $j$ this coordinate is considered at every
turn. At turn $j+k$ the constraint for history length $k$ is exactly
the next move of a local game started at $j$. Consequently the
projected tail converges to $x_i$. Coordinatewise convergence
gives convergence in the subspace. $\blacksquare$
