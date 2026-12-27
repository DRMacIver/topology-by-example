---
name: Specialisations into the diagonal
kind: general
concerns: {properties: [small-diagonal, countable]}
status: lean
lean: TopologyByExample.SmallDiagonal.countable_specializing
---
## Statement

If $X$ has a [small diagonal](../properties/small-diagonal.md), then only countably many pairs $(x,y)$ with
$x\ne y$ have a diagonal point in the closure of $\{(x,y)\}$.

## Proof

If this family were uncountable, it would have an uncountable
subfamily whose closure misses the diagonal. Even a single pair from
the family has closure meeting the diagonal. $\blacksquare$
