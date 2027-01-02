---
name: 'The same cube characterises both transversal dichotomies on dyadic compacta'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, dyadic, alpha-1]
status: lean
lean: TopologyByExample.Alpha.Transversal.dyadic
---
## Statement

Write $2^{\mathfrak b}$ for the product of $\mathfrak b$ copies of the
discrete two-point space, where $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md).
For a [dyadic compactum](../properties/dyadic.md) $X$ the following
conditions are equivalent.

1. $X$ has the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
2. $X$ has the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
3. $X$ contains no copy of the Cantor cube $2^{\mathfrak b}$.
4. The weight of $X$ is less than $\mathfrak b$.

## Proof

*Necessity.* Either dichotomy [excludes the cube](transversal-cube.md).
Since $\mathfrak b$ is [uncountable](bounding-number-bounds.md) and
[regular](bounding-number-regular.md), the
[embedding theorem for dyadic compacta](regular-weight-dyadic-cube.md)
then gives the weight bound.

*Sufficiency.* Below this weight all
[five $\alpha$-properties](dyadic-alpha-weight-criterion.md) hold.
In particular, $\alpha_{1.5}$ gives the
[full dichotomy](alpha-1-5-implies-full-transversal-dichotomy.md)
and $\alpha_3$ gives the
[partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md). $\blacksquare$
