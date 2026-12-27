---
name: "Factors of a $\\Delta$-space product"
kind: transfer
operator: product
clauses:
  - [~result.delta-set-space, arg1.delta-set-space]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.DeltaSetSpace.of_prod
---
## Statement

If $Y$ is nonempty and the [product](../operators/product.md)
$X\times Y$ is a [$\Delta$-space](../properties/delta-set-space.md), then $X$ is
a $\Delta$-space. The same holds with the factors interchanged.

## Proof

Fix $y\in Y$. The map $x\mapsto(x,y)$ is a
[continuous injection](delta-set-space-continuous-injections.md), which suffices. $\blacksquare$
