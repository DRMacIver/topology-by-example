---
name: "Factors of a Q-space product"
kind: transfer
operator: product
clauses:
  - [~result.every-subset-gdelta, arg1.every-subset-gdelta]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.EverySubsetGDelta.of_prod
---
## Statement

If $Y$ is nonempty and the [product](../operators/product.md)
$X\times Y$ is a [Q-space](../properties/every-subset-gdelta.md), then $X$ is
a Q-space. The same holds with the factors interchanged.

## Proof

Fix $y\in Y$. The map $x\mapsto(x,y)$ is a
[continuous injection](continuous-injections-every-subset-gdelta.md), which suffices. $\blacksquare$
