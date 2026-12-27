---
name: 'A weakly Volterra factor and an isolated point'
kind: transfer
operator: product
clauses:
  - [~arg1.weakly-volterra, ~arg2.has-isolated-point, result.weakly-volterra]
exchange: true
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.prod
---
## Statement

If $X$ is [weakly Volterra](../properties/weakly-volterra.md) and $Y$
has an [isolated point](../properties/has-isolated-point.md), then
$X\times Y$ is weakly Volterra. The same holds with the factors interchanged.

## Proof

For an isolated point $y$ in $Y$, the map $x\mapsto(x,y)$ is a
[continuous open map](open-image-weakly-volterra.md) from $X$ to
the product. $\blacksquare$
