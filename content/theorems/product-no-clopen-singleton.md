---
name: A product with a nontrivial connected space has no clopen singleton
kind: general
concerns:
  properties: [connected, subsingleton, has-closed-point, has-isolated-point]
  operators: [product]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.no_clopen_prod
---
## Statement

If $Y$ is [connected](../properties/connected.md) with at least two points,
then in $X\times Y$ no point is both [isolated](../properties/has-isolated-point.md)
and [closed](../properties/has-closed-point.md).

## Proof

If $\{(x,y)\}$ were clopen, its inverse image under $t\mapsto(x,t)$
would be a [clopen singleton in $Y$](connected-no-clopen-singleton.md).
$\blacksquare$
