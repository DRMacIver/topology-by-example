---
name: 'Three cardinal bounds for products with $\alpha_2$ or $\alpha_3$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, indiscrete]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.two_three_pi_of_bounds
---
## Statement

Let $k\in\{2,3\}$ and suppose every factor $X_i$ has $\alpha_k$.
Then $\prod_i X_i$ has $\alpha_k$ under the following bounds.

| Factors being counted | Upper bound on their number |
| --- | --- |
| Those with a non-indiscrete topology | $<\mathfrak b$ |
| Those failing $\alpha_1$ | $<\mathfrak h$ |
| Those failing $\alpha_{1.5}$ | $<\mathfrak t$ |

Here $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md),
$\mathfrak h$ the [distributivity number](alpha-half-products-below-distributivity.md)
and $\mathfrak t$ the [tower number](../axioms/tower-number-aleph-one.md).

## Proof

If the product is empty there is nothing to prove. Otherwise
each subproduct is nonempty. Group the factors into three parts.

1. The product of the $\alpha_1$ factors has $\alpha_1$ by the
   [bounding number criterion](alpha-1-product-bound.md).
2. The remaining $\alpha_{1.5}$ factors give an $\alpha_2$ product
   by [distributivity](alpha-half-products-below-distributivity.md).
3. The remaining factors give an $\alpha_k$ product by the
   [tower bound](alpha-products-below-tower.md).

Each of the three products therefore has $\alpha_k$. Use binary
preservation of [$\alpha_2$](product-alpha-2.md) or
[$\alpha_3$](product-alpha-3.md). $\blacksquare$

## Exact criteria under cardinal equalities

Two cases give exact criteria for nonempty products.

* If $\mathfrak t=\mathfrak b$, then for $k=2,3$ a product has
  $\alpha_k$ exactly when every factor has it and the first bound holds.
* If $\mathfrak h=\mathfrak b$, then a product of $\alpha_{1.5}$
  spaces has $\alpha_2$ exactly when the first bound holds.

The three cardinals satisfy $\mathfrak t\le\mathfrak h\le\mathfrak b$.

For the comparison $\mathfrak t\le\mathfrak h$, take fewer than
$\mathfrak t$ dense open families and any starting infinite set.
Meet the families in turn by thinning, taking pseudointersections
at limits and at the end by
[$\mathfrak p=\mathfrak t$](pseudo-intersection-number-eq-tower-number.md).
The final infinite set belongs to every family by openness. The [bound $\mathfrak h\le\mathfrak b$](alpha-half-products-below-distributivity.md)
comes from bounding increasing enumerations.

In a nonempty product every factor embeds, so the factor requirements
are necessary by [heredity](alpha-properties-hereditary.md). Even
$\alpha_4$ forces the first bound by the same
[bounding number criterion](alpha-1-product-bound.md).
Indiscrete spaces have $\alpha_1$, so the first bound implies the
other required bounds in the asserted cases of equality. With
$\mathfrak h=\mathfrak b$ and $\alpha_{1.5}$ factors the third
bound is automatic. $\blacksquare$
