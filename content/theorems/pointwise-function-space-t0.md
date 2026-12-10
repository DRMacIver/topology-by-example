---
name: Pointwise function space into a $T_0$ space is $T_0$
kind: transfer
operator: pointwise-function-space
clauses:
  - ['~arg2.t0', result.t0]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.t0Space
---
## Statement

If $Y$ is [$T_0$](../properties/t0.md), then the [pointwise function space](../operators/pointwise-function-space.md) $C_p(X, Y)$ is $T_0$.

## Proof

The space $C_p(X, Y)$ embeds into the product $Y^X$, which is $T_0$ whenever $Y$ is $T_0$. $\blacksquare$
