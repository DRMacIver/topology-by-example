---
name: 'Countably paracompact collectionwise Hausdorff W-spaces with closed specialisations are pseudonormal'
kind: general
concerns:
  properties: [w-space, countably-paracompact, collectionwise-hausdorff, has-closed-point, pseudonormal]
status: lean
lean: TopologyByExample.WSpace.pseudo_of_cp
---
## Statement

Suppose every point of a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md) specialises to a
[closed point](../properties/has-closed-point.md).
Then the space is [pseudonormal](../properties/pseudonormal.md).

## Proof

Let $A$ and $F$ be disjoint closed sets with $A$ countable.
For every $x\in A$, its closure misses $F$. Thus $x$ has an
[open neighbourhood](w-space-collectionwise-hausdorff-separation.md)
whose closure misses $F$. Together with the complement of $A$ these
neighbourhoods form a countable open cover.

Take a locally finite open refinement. The members meeting $A$
have closures disjoint from $F$. Their union covers $A$ and by
local finiteness its closure is the union of their closures.
The complement of this closure is the required neighbourhood of $F$. $\blacksquare$
