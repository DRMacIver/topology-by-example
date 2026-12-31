---
name: 'Pseudonormality using compact closures at pointwise countable type'
kind: general
concerns:
  properties: [countably-paracompact, collectionwise-hausdorff, pointwise-countable-type, has-closed-point, compact, pseudonormal]
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_of_compact_closures
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) space
of [pointwise countable type](../properties/pointwise-countable-type.md).
If each point specialises to a [closed point](../properties/has-closed-point.md)
and every [compact](../properties/compact.md) subset has compact closure,
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

Let $A$ and $F$ be disjoint closed sets with $A$ countable.
For each $x\in A$, its closure misses $F$, so by
[neighbourhood shrinking](collectionwise-hausdorff-pointwise-type-shrinking.md)
there is an open neighbourhood $U_x$ of $x$ whose closure misses $F$.

Take a locally finite open refinement of the countable cover consisting
of these $U_x$ and $X\setminus A$. Each member meeting $A$ is contained
in some $U_x$. The union of the members meeting $A$ is an open
neighbourhood of $A$, and by local finiteness its closure is the union
of their closures. This closure misses $F$, giving disjoint open
neighbourhoods. $\blacksquare$
