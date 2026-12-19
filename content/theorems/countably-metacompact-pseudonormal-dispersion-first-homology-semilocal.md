---
name: First homology and small loops in countably metacompact pseudonormal spaces with countable dispersion
kind: general
concerns:
  properties: [countably-metacompact, pseudonormal, has-countable-dispersion-set, semilocally-simply-connected]
status: lean
lean: TopologyByExample.DimensionClosedCurves.dispersion_semiSimple
---
## Statement

A [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) space $X$
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if $H_1(X;R)$ is finitely generated over some nonzero commutative ring $R$.

## Proof

By the [closed-point construction](countably-metacompact-pseudonormal-dispersion-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ with a countable
dispersion set.
Let $f:X\to Y$ be such a homotopy equivalence. The induced isomorphism
on homology makes $H_1(Y;R)$ finitely generated. Thus
[$Y$ is semilocally simply connected](r1-dispersion-first-homology-semilocal.md).

For each $x\in X$ choose a neighbourhood $V$ of $f(x)$ in which every
loop based at $f(x)$ contracts in $Y$. A loop in $f^{-1}(V)$ based at
$x$ maps to such a loop. Since $f$ induces an injection on fundamental
groups, the original loop contracts in $X$. $\blacksquare$
