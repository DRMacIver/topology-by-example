---
name: The γ-property test for products of real pointwise function spaces
kind: general
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_prod_iff_gerlitsNagy_sum
concerns:
  properties: [frechet-urysohn, tychonoff-space]
  operators: [sum, product, pointwise-function-space]
---
## Statement

For [Tychonoff](../properties/tychonoff-space.md) spaces $X$ and $Y$,
the product $C_p(X)\times C_p(Y)$ of their real pointwise function spaces
is [Fréchet–Urysohn](../properties/frechet-urysohn.md) exactly when the
[disjoint sum](../operators/sum.md) $X\sqcup Y$ satisfies
[$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md).

## Proof

The sum is Tychonoff. Apply the
[Gerlits–Nagy theorem](gerlits-nagy-pointwise-functions.md) to it and
[restrict to the two summands](pointwise-functions-sum.md) to identify
$C_p(X\sqcup Y)$ with the product. $\blacksquare$
