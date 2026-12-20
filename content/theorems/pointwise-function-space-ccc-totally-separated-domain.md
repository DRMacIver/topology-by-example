---
name: The countable chain condition on totally separated domains
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.totally-separated, ~arg2.separable, result.countable-chain-condition]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.ccc_of_totallySeparated
---
## Statement

If $X$ is [totally separated](../properties/totally-separated.md)
and $Y$ is [separable](../properties/separable.md), the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The [product theorem](products-separable-spaces-countable-chain-condition.md)
gives the countable chain condition for $Y^X$. By
[clopen interpolation](pointwise-function-space-dense-clopen.md),
$C_p(X,Y)$ is dense in this product, so it
[inherits the countable chain condition](ccc-dense-subspace.md).
$\blacksquare$
