---
name: Sequentiality for developable targets and the clopen topology
kind: general
concerns:
  properties: [developable, t1, sequential, zero-dimensional]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.sequential_iff_gerlitsNagy_clopen
---
## Statement

Suppose $Y$ is a [developable](../properties/developable.md)
[$T_1$ space](../properties/t1.md) with at least two points and that
$X$ or $Y$ is [zero-dimensional](../properties/zero-dimensional.md).
Then $C_p(X,Y)$ is [sequential](../properties/sequential.md) if and only
if the [clopen topology $X_c$](pointwise-clopen-domain.md) satisfies
[$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md).

## Proof

*The covering property.* Apply the [closed pair test](pointwise-clopen-gamma.md).

*Sequentiality.* The covering property makes $C_p(X_c,Y)$
[strictly Fréchet–Urysohn](pointwise-developable-selection.md), hence
Fréchet–Urysohn and sequential. This is the same pointwise space as
$C_p(X,Y)$. $\blacksquare$
