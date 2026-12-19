---
name: Sequential pointwise convergence forces a compact domain to be scattered
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.compact, ~arg1.t2, ~arg2.t1, ~result.sequential, arg1.scattered, arg2.totally-path-disconnected]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.scattered_or_totallyPathDisconnected
---
## Statement

Let $K$ be [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
and $Y$ a [$T_1$ space](../properties/t1.md) with a
[nonconstant path](../properties/totally-path-disconnected.md).
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(K,Y)$ is [sequential](../properties/sequential.md), then $K$
is [scattered](../properties/scattered.md).

## Proof

Otherwise $K$ [maps continuously onto the Hilbert cube](nonscattered-compactum-hilbert-cube-image.md).
Projection onto the first coordinate gives a continuous real function
whose range is $[0,1]$. Apply the [measure obstruction](measure-obstruction-pointwise-functions.md)
with Lebesgue measure, using complete regularity of $K$. $\blacksquare$
