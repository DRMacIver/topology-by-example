---
name: 'Continuous open maps from semi-Hausdorff spaces with at most one point in each fibre over a dense set are injective'
kind: general
concerns:
  properties: [semi-hausdorff]
status: lean
lean: TopologyByExample.BoundaryGerms.injective
---
## Statement

Let $f:X\to Y$ be continuous and open with
[semi-Hausdorff](../properties/semi-hausdorff.md) domain. If
$|f^{-1}(y)|\le 1$ for all $y$ in some dense subset of $Y$,
then $f$ is injective.

## Proof

For distinct $x,x'\in X$, choose a regular open set containing
$x$ and missing $x'$. It is
[saturated](open-map-regular-open-saturation.md), so
$f(x)\ne f(x')$. $\blacksquare$
