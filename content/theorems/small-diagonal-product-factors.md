---
name: The number of factors in a product with small diagonal
kind: general
concerns: {properties: [small-diagonal, countable]}
status: lean
lean: TopologyByExample.SmallDiagonal.countable_nontrivial
---
## Statement

A nonempty product with a [small diagonal](../properties/small-diagonal.md) has at most countably many factors
containing two or more points.

## Proof

Fix a point $x$ of the product. For each index $i$ with a nontrivial
factor, form a new point $x_i$ by changing only the $i$th coordinate.
All these points are different. Each basic neighbourhood of $x$ restricts
only finitely many coordinates and thus contains all but finitely many
$x_i$. The [convergence criterion](small-diagonal-cocountable-limits.md)
gives countability. $\blacksquare$
