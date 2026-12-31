---
name: Real direct sum with finite-dimensional fins
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FinnedDirectSum.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.FinnedDirectSum.nontrivial}
lean:
  type: TopologyByExample.FinnedDirectSum.Space
  module: TopologyByExample.Spaces.FinnedDirectSum
forms:
  subject: the real direct sum with finite-dimensional fins
---
## Definition

Let $\mathbb R^\infty$ be the [countable direct sum of real lines](../real-direct-sum/index.md).
Its points are finitely supported real sequences indexed from zero. A set is
open precisely when its intersection with each initial coordinate space
$\mathbb R^m$ is Euclidean open.

Write $e_j$ for the $j$th unit vector. The **real direct sum with
finite-dimensional fins** is the subspace
$$
X=\bigcup_{n\ge 0}P_n,\qquad
P_n=\operatorname{span}\{e_0,e_2,\ldots,e_{2n},e_{2n+1}\}.
$$

## Description

The integer grid makes $X$ a [CW-complex](cw-complex.md). A nonzero
odd coordinate singles out one of the planes $P_n$. Such points have
compact neighbourhoods and are dense, making $X$ [Baire](baire.md).

The span of all the even axes lies in $X$. In the strong Choquet game
the first player can keep marking points in this subspace, requiring
one more even coordinate to be nonzero at each turn. No point can meet
all these requirements, so $X$ is
[not strongly Choquet](strongly-choquet.md).
