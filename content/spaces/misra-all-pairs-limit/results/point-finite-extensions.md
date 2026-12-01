---
name: Point-finite families extend to the limit
status: lean
lean: TopologyByExample.MisraAllPairs.finite_limitSet_support
---
## Statement

A point-finite indexed family of subsets of any finite stage remains point finite after canonical extension to the limit by apex tails. If the original subsets are open, their extensions are open.

Here the *canonical extension* of $U\subseteq X_n$ is defined successively as follows. Keep $U$ on the old stage. In each copy attached along $(x,y)$, include the first apex and all cells of its sheet with row coordinate greater than $0$ when $x\in U$, and include the analogous second-sheet tail when $y\in U$. No row points are added. Iterate this rule on later stages, use preimages on earlier stages, and descend the compatible traces to the limit.

## Proof

At one attachment, an old point retains its original membership indices. A point represented in a fresh copy can belong to a tail extension only if at least one of that copy's two attachment points belongs to the original subset. Its membership indices therefore lie in the union of the two finite supports of the endpoints. Iterating proves point finiteness at every later stage. At an earlier stage, membership is pulled back along the finite composite of bonding maps, which also preserves point finiteness. Each limit point has a representative at some finite stage, so its membership indices form a finite set.

Tail patches of open sets are open, as are their iterates and their preimages on earlier stages. The compatible family of these open traces descends to an open subset in the quotient topology of the limit. $\blacksquare$
