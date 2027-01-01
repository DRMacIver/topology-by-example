---
name: 'The sharp product bound for transversal dichotomies on $\alpha_1$ factors'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, indiscrete, alpha-1]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.Grid.pi_iff
---
## Statement

Write $\mathfrak b$ for the [bounding number](bounding-dominating-splitting-numbers.md).
Let $X$ be a nonempty product of
[$\alpha_1$ spaces](../properties/alpha-1.md). The following conditions
are equivalent.

1. $X$ has the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
2. $X$ has the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
3. Fewer than $\mathfrak b$ factors are [non-indiscrete](../properties/indiscrete.md).

## Proof

*Necessity.* Either dichotomy forces the bound by the
[two grid obstructions](transversal-grid-product.md).

*Sufficiency.* The [product theorem for $\alpha_1$](alpha-1-product-bound.md)
gives $\alpha_1$ on the product. This implies
[$\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md) and hence the
[full dichotomy](alpha-1-5-implies-full-transversal-dichotomy.md).
Also, [$\alpha_{1.5}$ implies $\alpha_2$](alpha-1-5-implies-alpha-2.md),
which [implies $\alpha_3$](alpha-2-implies-alpha-3.md) and hence the
[partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md). $\blacksquare$
