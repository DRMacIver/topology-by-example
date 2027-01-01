---
name: 'The exact product criterion for cofinite capture on every row'
kind: general
concerns:
  properties: [full-transversal-dichotomy, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.allRows_pi_iff
---
## Statement

A nonempty product $X=\prod_{i\in I}X_i$ has
[cofinite capture on every row](transversal-all-rows.md)
if and only if both of the following conditions hold.

* Every $X_i$ has cofinite capture on every row.
* Fewer than $\mathfrak b$ factors are
  [non-indiscrete](../properties/indiscrete.md), where $\mathfrak b$
  is the [bounding number](bounding-dominating-splitting-numbers.md).

## Proof

*From the factors and the bound to the product.* Let $x\in X$.
Apply the [criterion at a point of a product](transversal-all-rows-coordinates.md)
to the points $x_i$ in the factors. It gives cofinite capture on
every row at $x$. This works at each point of $X$.

*From the product to the factors and the bound.* Fix a point $z\in X$.
For each $i$, varying the $i$th coordinate of $z$ while keeping the
others fixed embeds $X_i$ into $X$. Indeed, each coordinate of this
map is constant or the identity, and the projection $\pi_i$ restricts
to its inverse on the image. Thus the condition
[passes to each factor](transversal-all-rows-inducing.md).

Cofinite capture on every row implies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
by restricting to disjoint rows and retaining the conclusion on
infinitely many rows. With at least $\mathfrak b$ non-indiscrete
factors the [large product theorem](transversal-grid-product.md)
rules out that dichotomy on the nonempty product $X$. This proves
the bound. $\blacksquare$

For a [binary product](transversal-all-rows-binary.md) the bound
is automatic. When every factor has cofinite capture on every row,
the same bound
[characterises the full transversal dichotomy in the product](transversal-all-rows-full-product.md).

## Omitting factors

In the product test for the two full dichotomies one can
[set aside these factors](transversal-groupwise-omit.md)
under the stated size and sequence conditions.
