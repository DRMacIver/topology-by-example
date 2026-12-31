---
name: 'Pseudonormality by shrinking at first countable closed points'
kind: general
concerns:
  properties: [countably-paracompact, collectionwise-hausdorff, first-countable, has-closed-point, pseudonormal]
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_of_first
---
## Statement

Suppose a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space is [first countable](../properties/first-countable.md).
If each point specialises to a [closed point](../properties/has-closed-point.md),
the space is [pseudonormal](../properties/pseudonormal.md).

## Proof

Let $A$ and $F$ be disjoint closed sets with $A$ countable.
For $x\in A$ choose a closed specialisation $p$, which belongs to $A$.
The compact singleton $\{p\}$ has a countable outer base and misses
$F$. Thus it can be [separated from $F$](collectionwise-hausdorff-compact-outer-separation.md)
by disjoint open neighbourhoods. The one at $p$ contains $x$ and its
closure misses $F$. The [locally finite refinement argument](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md)
now separates $A$ and $F$. $\blacksquare$
