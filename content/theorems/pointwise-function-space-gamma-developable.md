---
name: Pointwise convergence on γ-spaces
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.gamma-space, ~arg2.developable, result.frechet-urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_of_omegaGamma
---
## Statement

If $X$ has the [Gerlits–Nagy γ property](../properties/gamma-space.md)
and $Y$ is [developable](../properties/developable.md), the
[pointwise function space](../operators/pointwise-function-space.md) $C_p(X,Y)$
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The γ property gives [diagonal selection](gamma-cover-diagonal-selection.md)
from open $\omega$-covers. Thus $C_p(X,Y)$ is
[strictly Fréchet–Urysohn](pointwise-developable-selection.md).
Applying this selection property to a constant sequence of sets gives
the Fréchet–Urysohn property. $\blacksquare$
