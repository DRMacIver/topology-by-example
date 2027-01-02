---
name: 'The full transversal dichotomy in products and the groupwise density number'
kind: general
concerns:
  properties: [full-transversal-dichotomy, indiscrete, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.full_pi_iff_of_groupwise
---
## Statement

Let $X=\prod_{i\in I}X_i$ be nonempty. Let $R$ consist of the
indices of the [non-indiscrete](../properties/indiscrete.md) factors
and $J$ of the indices of the factors failing
[cofinite capture on every row](transversal-all-rows.md).
Suppose
$$
 |R|<\mathfrak b\quad\Longrightarrow\quad |J|<\mathfrak g,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md)
and $\mathfrak g$ the [groupwise density number](transversal-groupwise-ideals.md).

Then $X$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if at least one of the following holds.

1. Every factor satisfies the [unrestricted full dichotomy](transversal-overlap.md)
   and $|R|<\mathfrak b$.
2. Some $X_i$ satisfies the full transversal dichotomy and
   $\prod_{j\ne i}X_j$ has
   [no convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md).

## Proof

*From either condition to the product.* In the first case the
[criterion for overlapping rows](transversal-groupwise-overlap.md)
gives the unrestricted full dichotomy on $X$, which includes the
disjoint case. In the second, split off $X_i$ and apply the
[product theorem with no convergent sequence of distinct points in the other factor](transversal-product-no-sequence.md).

*From the product to the alternatives.* The
[large product theorem](transversal-grid-product.md) forces
$|R|<\mathfrak b$. Suppose some $X_i$ fails the unrestricted
dichotomy. In the decomposition
$$
 X\cong X_i\times\prod_{j\ne i}X_j
$$
both factors are nonempty. By the
[binary product criterion](transversal-full-product.md), $X_i$
satisfies the full dichotomy and a convergent sequence of distinct
points in the complementary product would force the unrestricted
dichotomy on $X_i$. This gives the second alternative. $\blacksquare$

## Two special cases

The same alternatives characterise the full dichotomy whenever
$J$ is countable. If $\mathfrak b\le\mathfrak g$, they characterise
it for all nonempty products. In each case the
[bound on $J$ follows automatically](transversal-groupwise-overlap.md).
$\blacksquare$

## A necessary condition for failure

For any nonempty product, define $R$ and $J$ as above. Suppose
only that all factors satisfy the unrestricted dichotomy,
$|R|<\mathfrak b$, and the product fails the full dichotomy.
Then $\mathfrak g\le |J|$, since otherwise the assumed implication
in the theorem would hold and its first alternative would apply.
The product also fails the unrestricted
dichotomy, so the [reduction to the exceptional factors](transversal-groupwise-exponent.md)
gives a countable space with the unrestricted dichotomy whose
power indexed by $J$ fails the full dichotomy. $\blacksquare$

## Comparing the two tests on a given product

The [fixed product criterion](transversal-fixed-product.md) compares
the two full dichotomies when all factors allow overlaps. For
arbitrary factors a [single exceptional factor](transversal-fixed-exception.md)
accounts for every difference between the two tests.
