---
name: "The product of a Q-space with a σ-closed-discrete space"
kind: transfer
operator: product
clauses:
  - [~arg1.every-subset-gdelta, ~arg2.sigma-closed-discrete, result.every-subset-gdelta]
exchange: true
status: lean
lean: TopologyByExample.EverySubsetGDelta.prod_of_sigmaClosedDiscrete
---
## Statement

The [product](../operators/product.md) of a [Q-space](../properties/every-subset-gdelta.md)
with a [σ-closed-discrete](../properties/sigma-closed-discrete.md)
space is a Q-space.

## Proof

Let $X$ be a Q-space and write $Y$ as the union of countably
many closed discrete subspaces $D_n$. Each $X\times D_n$ is a
[topological sum](every-subset-gdelta-topological-sums.md) of copies of $X$,
hence a Q-space. These subspaces are closed and cover
$X\times Y$, so the [closed union theorem](every-subset-gdelta-closed-unions.md)
applies. $\blacksquare$
