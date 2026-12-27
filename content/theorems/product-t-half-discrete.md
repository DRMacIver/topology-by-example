---
name: 'A $T_{1/2}$ space times a discrete space is $T_{1/2}$'
kind: transfer
operator: product
clauses:
  - [~arg1.t-half, ~arg2.discrete, result.t-half]
exchange: true
status: lean
lean: TopologyByExample.THalfSpace.prod_discrete
---
## Statement

If $X$ is [$T_{1/2}$](../properties/t-half.md) and $Y$ is
[discrete](../properties/discrete.md), then $X\times Y$ is $T_{1/2}$.
The same holds with the factors interchanged.

## Proof

The product is a disjoint union of open and closed copies $X\times\{y\}$
of $X$ for $y\in Y$. Each singleton is open or closed in its copy. As the copy is both open
and closed, the singleton is open or closed in the product. $\blacksquare$
