---
name: The countable chain condition for pointwise convergence
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~arg1.t1, ~arg2.separable, ~arg2.path-connected, result.countable-chain-condition]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.countableChainCondition
---
## Statement

If $X$ is [completely regular](../properties/completely-regular.md)
and [$T_1$](../properties/t1.md), and $Y$ is
[separable](../properties/separable.md) and [path connected](../properties/path-connected.md),
then $C_p(X,Y)$ satisfies the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

The product $Y^X$ satisfies the
[countable chain condition for products of separable spaces](products-separable-spaces-countable-chain-condition.md).
The subspace $C_p(X,Y)$ is [dense](pointwise-function-space-dense-product.md)
and so [inherits the countable chain condition](ccc-dense-subspace.md).
$\blacksquare$
