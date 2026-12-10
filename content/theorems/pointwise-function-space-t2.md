---
name: Pointwise function space into a Hausdorff space is Hausdorff
kind: transfer
operator: pointwise-function-space
clauses:
  - ['~arg2.t2', result.t2]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.t2Space
---
## Statement

If $Y$ is [Hausdorff](../properties/t2.md), then the [pointwise function space](../operators/pointwise-function-space.md) $C_p(X, Y)$ is Hausdorff.

## Proof

The space $C_p(X, Y)$ embeds into the product $Y^X$, which is Hausdorff whenever $Y$ is Hausdorff. $\blacksquare$
