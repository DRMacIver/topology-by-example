---
name: '$\alpha_4$ implies $\alpha_2$ in pointwise function spaces whose metrizable target contains a path'
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg2.metrizable, ~result.alpha-4, arg2.totally-path-disconnected, result.alpha-2]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.two_or_totallyPathDisconnected
---
## Statement

Let $Y$ be [metrizable](../properties/metrizable.md). If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [$\alpha_4$](../properties/alpha-4.md) then $Y$ is
[totally path disconnected](../properties/totally-path-disconnected.md)
or $C_p(X,Y)$ has [$\alpha_2$](../properties/alpha-2.md).

## Proof

If $Y$ contains a path with distinct endpoints, use the
[path test theorem](pointwise-alpha-path-tests.md) with $Z=Y$.
$\blacksquare$
