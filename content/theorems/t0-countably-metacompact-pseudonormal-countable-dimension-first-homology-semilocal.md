---
name: First homology and small loops in countably metacompact pseudonormal T₀ spaces of countable dimension and covering dimension at most one
kind: general
concerns:
  properties: [t0, countably-metacompact, pseudonormal, countable-dimensional, dim-at-most-one, semilocally-simply-connected]
status: lean
lean: TopologyByExample.DimensionClosedCurves.dimension_semiSimple
---
## Statement

A [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space $X$
of [countable dimension](../properties/countable-dimensional.md)
and [covering dimension at most one](../properties/dim-at-most-one.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if $H_1(X;R)$ is finitely generated over some nonzero commutative ring $R$.

## Proof

By the [closed-point construction](t0-countably-metacompact-pseudonormal-countable-dimension-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ of covering
dimension at most one.
Let $f:X\to Y$ be such a homotopy equivalence. The induced isomorphism
on homology makes $H_1(Y;R)$ finitely generated. Thus
[$Y$ is semilocally simply connected](weak-hausdorff-first-homology-semilocal.md).

For each $x\in X$ choose a neighbourhood $V$ of $f(x)$ in which every
loop based at $f(x)$ contracts in $Y$. A loop in $f^{-1}(V)$ based at
$x$ maps to such a loop. Since $f$ induces an injection on fundamental
groups, the original loop contracts in $X$. $\blacksquare$
