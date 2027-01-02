---
name: 'Equivalence of the two full dichotomies with infinitely many nonsingleton factors'
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.fullAt_pi_iff_unrestricted_of_infinite
---
## Statement

Suppose infinitely many $X_i$ have at least two points. At every
point of $\prod_i X_i$ the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and the [unrestricted full dichotomy](transversal-overlap.md) are
equivalent.

## Proof

Choose countably many distinct indices of nonsingleton factors.
Put the even-numbered choices in one part and all remaining indices
in the other. The original product is homeomorphic to the product
of the two subproducts, by restriction and concatenation of tuples.

Fix any point. In each subproduct produce an injective sequence
tending to its coordinate by changing the prescribed tuple in a
different chosen nonsingleton factor at each step. Each individual
coordinate is eventually unchanged, giving convergence. Now apply
the [criterion for a pair](transversal-fixed-pair.md). $\blacksquare$

## Consequence

Applying this result at every point shows that the two space
properties agree on the product.
