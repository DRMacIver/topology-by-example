---
name: 'Counting the factors that affect the unrestricted full dichotomy'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.unrestrictedFull_pi_iff
---
## Statement

Let $X=\prod_{i\in I}X_i$ be nonempty. Suppose fewer than
$\mathfrak h$ factors [fail $\alpha_1$](../properties/alpha-1.md).
Then $X$ satisfies the [unrestricted full dichotomy](transversal-overlap.md)
if and only if both conditions hold.

* Every factor satisfies the unrestricted full dichotomy.
* Fewer than $\mathfrak b$ factors are
  [non-indiscrete](../properties/indiscrete.md).

Here $\mathfrak h$ is the [distributivity number](alpha-half-products-below-distributivity.md)
and $\mathfrak b$ the [bounding number](bounding-dominating-splitting-numbers.md).

## Proof

*From the factors to the product.* Split the factors into those
with $\alpha_1$ and the rest. Both subproducts are nonempty since
a point of $X$ restricts to each group of coordinates.

The first subproduct has $\alpha_1$ by the
[bounding number criterion](alpha-1-product-bound.md), since the
bound on non-indiscrete factors still holds in this group.
Thus it [satisfies the unrestricted full dichotomy](transversal-overlap.md).
The second subproduct satisfies the same dichotomy by the
[product theorem below $\mathfrak h$](transversal-small-overlap.md).
Regrouping coordinates identifies $X$ with the product of these
two spaces, so the [binary product theorem](transversal-product-overlap.md)
applies. The sufficient conditions also work when a factor is
empty, since then the product has no points to test.

*From the product to the factors and the bound.* Fix a point of $X$.
Varying just the $i$th coordinate embeds $X_i$ into $X$. Thus the
unrestricted full dichotomy [passes to each factor](transversal-overlap-inducing.md).
It also gives the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
on $X$ by taking disjoint rows. With at least $\mathfrak b$
non-indiscrete factors this would
[fail by the grid construction](transversal-grid-product.md).
$\blacksquare$

## A further product criterion

The [groupwise density argument](transversal-groupwise-overlap.md)
gives a version using $\mathfrak g$ and counting failures of
cofinite capture on every row.
