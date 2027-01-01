---
name: 'The exceptional factor in an arbitrary product'
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.full_pi_iff_unrestricted_or_exception
---
## Statement

The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds on $\prod_i X_i$ if and only if at least one of the following
conditions holds.

* The [unrestricted full dichotomy](transversal-overlap.md) holds
  on the product.
* For some $i$ the full transversal dichotomy holds on $X_i$ and
  $\prod_{j\ne i}X_j$ admits no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

If the product has no points the first alternative is vacuous.
Suppose it has a point and satisfies the ordinary dichotomy.
If the unrestricted form holds on each factor, the
[fixed product theorem](transversal-fixed-product.md) upgrades
the ordinary dichotomy on the product to its unrestricted form.
Otherwise choose a factor $X_i$ failing it. Every section at a fixed
complementary tuple is a copy of $X_i$, so the
[subspace theorem](subspace-full-transversal.md) gives the ordinary
condition on $X_i$. A sequence of distinct points tending to any
complementary tuple would [supply labels](transversal-product-labels.md)
at every point of $X_i$, a contradiction.

The converse follows from the [pointwise criterion](transversal-fixed-point-exception.md)
applied at each tuple. $\blacksquare$
