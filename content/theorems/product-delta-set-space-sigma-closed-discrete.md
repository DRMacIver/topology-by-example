---
name: "The product of a $\\Delta$-space with a σ-closed-discrete space"
kind: transfer
operator: product
clauses:
  - [~arg1.delta-set-space, ~arg2.sigma-closed-discrete, result.delta-set-space]
exchange: true
status: lean
lean: TopologyByExample.DeltaSetSpace.prod_of_sigmaClosedDiscrete
---
## Statement

The [product](../operators/product.md) of a [$\Delta$-space](../properties/delta-set-space.md)
with a [σ-closed-discrete](../properties/sigma-closed-discrete.md)
space is a $\Delta$-space.

## Proof

Let $X$ be a $\Delta$-space and write $Y$ as the union of countably
many closed discrete subspaces $D_n$. Each $X\times D_n$ is a
[topological sum](delta-set-space-topological-sums.md) of copies of $X$,
hence a $\Delta$-space. These subspaces are closed and cover
$X\times Y$, so the [closed union theorem](delta-set-space-closed-unions.md)
applies. $\blacksquare$
