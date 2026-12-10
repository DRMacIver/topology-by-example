---
name: Pointwise function space into a completely regular space is completely regular
kind: transfer
operator: pointwise-function-space
clauses:
  - ['~arg2.completely-regular', result.completely-regular]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.completelyRegularSpace
---
## Statement

If $Y$ is [completely regular](../properties/completely-regular.md), then the [pointwise function space](../operators/pointwise-function-space.md) $C_p(X, Y)$ is completely regular.

## Proof

The space $C_p(X, Y)$ embeds into the product $Y^X$, which is completely regular whenever $Y$ is completely regular. $\blacksquare$
