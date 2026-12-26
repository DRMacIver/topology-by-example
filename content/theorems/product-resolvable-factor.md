---
name: 'A product with a resolvable factor is resolvable'
kind: transfer
operator: product
clauses:
  - [~arg1.resolvable, result.resolvable]
exchange: true
status: lean
lean: TopologyByExample.ResolvableSpace.prod_left
---
## Statement

If either $X$ or $Y$ is [resolvable](../properties/resolvable.md), so is
their [product](../operators/product.md).

## Proof

If $A,B$ are disjoint dense subsets of $X$, then $A\times Y$ and
$B\times Y$ are disjoint and meet every nonempty open rectangle.
The same argument applies with the factors interchanged. $\blacksquare$
