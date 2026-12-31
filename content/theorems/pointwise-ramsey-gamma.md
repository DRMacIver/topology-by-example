---
name: 'The Ramsey property of pointwise function spaces on domains satisfying $S_1(\Omega,\Gamma)$'
kind: general
concerns:
  properties: [gamma-space, pseudometrizable, strictly-frechet-urysohn, alpha-4]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.ramsey_of_gamma
---
## Statement

If $X$ satisfies [$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md)
and $Y$ is [pseudometrizable](../properties/pseudometrizable.md), then
the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [Ramsey property](bisequential-ramsey.md).

## Proof

The real line is developable, so $C_p(X,\mathbb R)$ is
[strictly Fréchet–Urysohn](pointwise-developable-selection.md).
It therefore has [$\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md)
and hence $\alpha_4$. The real interval from zero to one supplies
the [path test](pointwise-ramsey-path.md) for $Y$. $\blacksquare$
