---
name: 'The full transversal dichotomy in products with one possible exceptional factor'
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence, alpha-1, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.full_pi_iff_of_bounds
---
## Statement

Let $X=\prod_{i\in I}X_i$ be nonempty. Write $J$ for the set
of indices where $X_i$ is [not indiscrete](../properties/indiscrete.md)
and $K$ for the set of indices where $X_i$
[fails $\alpha_1$](../properties/alpha-1.md). Assume the implication
$$
 |J|<\mathfrak b\quad\Longrightarrow\quad |K|<\mathfrak h,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md)
and $\mathfrak h$ the [distributivity number](alpha-half-products-below-distributivity.md).

Then $X$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if at least one of the following conditions holds.

1. Every factor satisfies the [unrestricted full dichotomy](transversal-overlap.md)
   and $|J|<\mathfrak b$.
2. For some $i\in I$, the factor $X_i$ satisfies the full
   transversal dichotomy and $\prod_{j\ne i}X_j$ has
   [no convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md).

## Proof

*From either condition to the product.* In the first case the
assumed implication gives $|K|<\mathfrak h$. Thus the
[criterion for overlapping rows](transversal-product-overlap-bounds.md)
gives the unrestricted full dichotomy on $X$, which includes the
test for disjoint rows. In the second case write
$X\cong X_i\times\prod_{j\ne i}X_j$ and apply the
[product theorem with a factor having no such sequence](transversal-product-no-sequence.md).

*From the product to the alternatives.* The
[grid construction](transversal-grid-product.md) forces
$|J|<\mathfrak b$. If every factor satisfies the unrestricted
full dichotomy, this gives the first condition.

Otherwise choose $i$ where the unrestricted full dichotomy fails.
The two spaces in the decomposition
$X\cong X_i\times\prod_{j\ne i}X_j$ are nonempty, so the
[binary product criterion](transversal-full-product.md) gives
the full transversal dichotomy on $X_i$. If the complementary
product had a convergent sequence of distinct points, the same
criterion would give the unrestricted full dichotomy on $X_i$.
This proves the second condition. $\blacksquare$

## Arbitrary products under $\mathfrak h=\mathfrak b$

If $\mathfrak h=\mathfrak b$, the two alternatives above characterise
the full transversal dichotomy for every nonempty product. Indeed,
$K\subseteq J$ since in an indiscrete space the union of the rows
itself witnesses $\alpha_1$. Thus $|J|<\mathfrak b$ implies
$|K|<\mathfrak h$. $\blacksquare$

## Counting fewer exceptional factors

There is also a [criterion using the groupwise density number](transversal-groupwise-product.md).
When there are fewer than $\mathfrak b$ non-indiscrete factors,
its additional bound counts only factors failing
[cofinite capture on every row](transversal-all-rows.md).
