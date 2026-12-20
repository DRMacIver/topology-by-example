---
name: Continuous maps are dense in the full product for a path connected target
kind: general
concerns:
  properties: [completely-regular, t1, path-connected]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.denseRange_toFun
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and [$T_1$](../properties/t1.md), and let $Y$ be
[path connected](../properties/path-connected.md). Then the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is dense in $Y^X$.

## Proof

If $Y$ is empty, every function $X\to Y$ is continuous. Otherwise take
a function in a nonempty basic open subset of the product. By
[finite interpolation](pointwise-function-space-interpolation.md)
there is a continuous function agreeing with it on the finitely many
coordinates specifying the basic open set. $\blacksquare$
