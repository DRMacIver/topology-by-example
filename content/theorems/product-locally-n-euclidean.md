---
name: 'Products of two locally $n$-Euclidean spaces, possibly of different dimensions, are locally $n$-Euclidean'
kind: transfer
operator: product
clauses:
  - [~arg1.locally-n-euclidean, ~arg2.locally-n-euclidean, result.locally-n-euclidean]
status: lean
lean: TopologyByExample.BoundaryGerms.prod_fixed
lean_proof: TopologyByExample.BoundaryGerms.prod_fixed (b := false)
---
## Statement

If $X$ and $Y$ are both
[locally $n$-Euclidean](../properties/locally-n-euclidean.md), possibly with
different values of $n$, then their [product](../operators/product.md) is
locally $n$-Euclidean for some $n$.

## Proof

Let $m$ and $n$ be the dimensions of $X$ and $Y$.
Take products of charts. The product of the chart domains is
open, and the target is open in $\mathbb R^m\times\mathbb R^n$.
Concatenating coordinates identifies this model with
$\mathbb R^{m+n}$. $\blacksquare$

So the dimensions of the factors add.
