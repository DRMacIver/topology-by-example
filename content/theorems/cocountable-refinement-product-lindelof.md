---
name: Lindelöf products after countable deletions in one factor
kind: general
concerns:
  properties: [lindelof]
  operators: [cocountable-refinement, product]
status: lean
lean: TopologyByExample.CocountableRefinement.prod_iff
---
## Statement

Let $X^*$ be the [cocountable refinement](../operators/cocountable-refinement.md)
of $X$. For any space $Y$, the [product](../operators/product.md)
$X^*\times Y$ is [Lindelöf](../properties/lindelof.md) if and only if
$X\times Y$ is Lindelöf.

## Proof

The identity from the refined product to the original product is a
continuous surjection, giving the forward implication.

Suppose $X\times Y$ is Lindelöf. Refine an open cover of $X^*\times Y$
by rectangles $(U\setminus C)\times V$ with $U$ open in $X$, $V$ open
in $Y$ and $C$ countable. Enlarge each rectangle to $U\times V$ and
choose countably many of these enlarged rectangles covering $X\times Y$.

The corresponding smaller rectangles can miss points only in the
vertical slices over the union of the chosen sets $C$. There are
countably many such slices. Each is homeomorphic to $Y$, which is
Lindelöf by projection whenever $X$ is nonempty. Cover each slice by
countably many more members of the original cover. These and the members
containing the chosen smaller rectangles suffice. $\blacksquare$
