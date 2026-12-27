---
name: Lindelöf deleted square
aliases: [Lindelöf off-diagonal, Lindelöf complement of the diagonal]
role: secondary
counted: false
lean: (TopologyByExample.LindelofDeletedSquare X)
lean_invariant: TopologyByExample.LindelofDeletedSquare.invariant
forms:
  noun: a Lindelöf deleted square
  predicate: has a Lindelöf deleted square
  negation: does not have a Lindelöf deleted square
  plural: have Lindelöf deleted squares
  plural_negation: do not have Lindelöf deleted squares
---
## Definition

A space $X$ has a **Lindelöf deleted square** if the subspace
$$
(X\times X)\setminus\Delta_X=\{(x,y)\in X\times X:x\ne y\}
$$
of the [square](../operators/product.md) is [Lindelöf](lindelof.md).

## Motivation

For a space with a [$G_\delta$-diagonal](gdelta-diagonal.md), this condition
[equivalently tests](../theorems/lindelof-square-gdelta-diagonal-deleted.md)
whether the [whole square is Lindelöf](../theorems/lindelof-deleted-square-implies-lindelof-square.md).
In a Hausdorff space a cover of the deleted square by open
rectangles with disjoint sides gives a [countable family separating points](../theorems/lindelof-deleted-square-separating.md).
In Hausdorff [Lindelöf Σ-spaces](lindelof-sigma.md) this recovers
[a countable network](../theorems/lindelof-sigma-deleted-square-network.md).
