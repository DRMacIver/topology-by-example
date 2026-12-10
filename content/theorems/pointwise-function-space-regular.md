---
name: Pointwise function space into a regular space is regular
kind: transfer
operator: pointwise-function-space
clauses:
  - ['~arg2.regular', result.regular]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.regularSpace
---
## Statement

If $Y$ is [regular](../properties/regular.md), then the [pointwise function space](../operators/pointwise-function-space.md) $C_p(X, Y)$ is regular.

## Proof

The space $C_p(X, Y)$ embeds into the product $Y^X$, which is regular whenever $Y$ is regular. $\blacksquare$
