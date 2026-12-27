---
name: 'Restrictions on the factors of a $T_{1/2}$ product'
kind: transfer
operator: product
clauses:
  - [~result.t-half, arg1.t1, arg2.discrete]
exchange: true
status: lean
lean: TopologyByExample.THalfSpace.product_constraint
---
## Statement

If $X\times Y$ is [$T_{1/2}$](../properties/t-half.md), then $X$ is
[$T_1$](../properties/t1.md) or $Y$ is [discrete](../properties/discrete.md).
The same holds with $X$ and $Y$ interchanged.

## Proof

Suppose $y$ is nonisolated in $Y$. For each $x\in X$ the singleton
$\{(x,y)\}$ cannot be open, since its projection to $Y$ is not open.
Thus it is closed, and closedness in $X\times\{y\}$ gives closedness
of $\{x\}$ in $X$. $\blacksquare$
