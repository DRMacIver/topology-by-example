---
name: The full transversal dichotomy in countable products
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.full_pi_iff
---
## Statement

Let $I$ be countable and $X=\prod_{i\in I}X_i$ nonempty.
Then $X$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if at least one of the following conditions holds.

1. Every factor satisfies the [unrestricted full dichotomy](transversal-overlap.md).
2. Some factor $X_i$ satisfies the full transversal dichotomy
   and the complementary product $\prod_{j\ne i}X_j$ has
   [no convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md).

## Proof

*From the factors to the product.* In the first case use
[preservation of the unrestricted full dichotomy under countable products](transversal-small-overlap.md)
and then restrict to disjoint rows. In the second case apply the
[product theorem with a factor having no such sequence](transversal-product-no-sequence.md)
to $X_i\times\prod_{j\ne i}X_j$.

*From the product to the alternatives.* Both cardinal bounds in
the [general product criterion](transversal-full-product-bounds.md)
hold since
[$\aleph_0<\mathfrak h$](transversal-small-overlap.md) and
[$\mathfrak h\le\mathfrak b$](alpha-half-products-below-distributivity.md).
The criterion therefore gives one of the two alternatives.
$\blacksquare$
