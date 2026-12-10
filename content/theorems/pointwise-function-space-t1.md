---
name: Pointwise function space into a $T_1$ space is $T_1$
kind: transfer
operator: pointwise-function-space
clauses:
  - ['~arg2.t1', result.t1]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.t1Space
---
## Statement

If $Y$ is [$T_1$](../properties/t1.md), then the [pointwise function space](../operators/pointwise-function-space.md) $C_p(X, Y)$ is $T_1$.

## Proof

The space $C_p(X, Y)$ embeds into the product $Y^X$, which is $T_1$ whenever $Y$ is $T_1$. $\blacksquare$
