---
name: Compact pointwise function spaces on discrete domains
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.discrete, ~arg2.compact, result.compact]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.compact_of_discrete
---
## Statement

If $X$ is [discrete](../properties/discrete.md) and $Y$
[compact](../properties/compact.md), then the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is compact.

## Proof

Every map out of $X$ is continuous, so $C_p(X,Y)$ is the full product
$Y^X$, compact by Tychonoff's theorem. $\blacksquare$
