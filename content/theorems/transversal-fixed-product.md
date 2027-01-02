---
name: 'The two full dichotomies on a product of spaces with the unrestricted form'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.fullAt_pi_iff_unrestricted_of_factors
---
## Statement

Let $x\in\prod_{i\in I}X_i$. Suppose the
[unrestricted full dichotomy](transversal-overlap.md) holds at each
$x_i$. Then it holds at $x$ if and only if the ordinary
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x$.

## Proof

If infinitely many factors have at least two points, use the
[result for infinitely many nonsingleton factors](transversal-fixed-infinite.md).
Otherwise there are only finitely many coordinates where $x_i$ has
a proper neighbourhood or
[cofinite capture on every row](transversal-all-rows.md) fails.
Indeed, in a singleton there are no infinite rows to test.

Both finite sets of indices meet the bounds of the
[unrestricted product criterion](transversal-groupwise-point.md).
Hence the unrestricted form holds at $x$ in this case, and the
ordinary form follows by restricting to disjoint rows. $\blacksquare$

## Consequence

The two space properties agree on any given product of spaces
satisfying the unrestricted form.
