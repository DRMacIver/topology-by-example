---
name: 'When a product has $\alpha_{1.5}$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, has-nontrivial-convergent-sequence]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.half_pi_iff
---
## Statement

A nonempty product $\prod_i X_i$ has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if at least
one of the following conditions holds.

* The product has [$\alpha_1$](../properties/alpha-1.md).
* Some $X_i$ has $\alpha_{1.5}$ and $\prod_{j\ne i}X_j$ has no
  [convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Suppose first that the product has $\alpha_{1.5}$. In particular it
has $\alpha_4$, so the
[bound on the number of non-indiscrete factors](alpha-1-product-bound.md)
holds. If the product fails $\alpha_1$, that same criterion gives a
factor $X_i$ failing $\alpha_1$. It still has $\alpha_{1.5}$ by
[heredity](alpha-properties-hereditary.md). Splitting off this factor,
a convergent sequence of distinct points in the remaining product would
[force $\alpha_1$ in $X_i$](product-alpha-1-5-convergent-sequence.md).
Thus the second condition holds.

Conversely, [$\alpha_1$ implies $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md).
In the second case, splitting off $X_i$ gives
[a product preserving $\alpha_{1.5}$](product-alpha-1-5-no-sequence.md).
$\blacksquare$
