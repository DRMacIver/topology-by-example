---
name: 'The full transversal dichotomy in products of spaces with cofinite capture on every row'
kind: general
concerns:
  properties: [full-transversal-dichotomy, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.full_pi_iff_of_allRows
---
## Statement

Let $X=\prod_{i\in I}X_i$ be nonempty. Suppose every factor has
[cofinite capture on every row](transversal-all-rows.md).
Then $X$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if fewer than $\mathfrak b$ factors are
[non-indiscrete](../properties/indiscrete.md), where $\mathfrak b$
is the [bounding number](bounding-dominating-splitting-numbers.md).

## Proof

*Below the bound.* The [product criterion](transversal-all-rows-product.md)
gives cofinite capture on every row in $X$. For disjoint rows, if
each thinning admits a full transversal converging to the given
point, we therefore get a single converging set containing all but
finitely many points of every original row. In particular it does
so for infinitely many rows, as the full dichotomy requires.

*Necessity of the bound.* If at least $\mathfrak b$ factors are
non-indiscrete, the [large product theorem](transversal-grid-product.md)
gives failure of the full dichotomy on $X$. $\blacksquare$

Thus within this class of products, the full dichotomy already
implies cofinite capture on every row. To check the hypothesis
on each factor one may use the
[network criterion](transversal-all-rows-network.md) or the
[analytic criterion](transversal-all-rows-analytic.md).
