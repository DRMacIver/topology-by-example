---
name: Products of locally Euclidean spaces of fixed dimensions
kind: transfer
operator: product
clauses:
  - [~arg1.locally-n-euclidean, ~arg2.locally-n-euclidean, result.locally-n-euclidean]
status: lean
lean: TopologyByExample.BoundaryGerms.prod_fixed
lean_proof: TopologyByExample.BoundaryGerms.prod_fixed (b := false)
---
## Statement

If $X$ and $Y$ are [locally Euclidean of fixed dimensions](../properties/locally-n-euclidean.md)
$m$ and $n$, then $X\times Y$ is locally Euclidean of fixed
dimension $m+n$.

## Proof

Take products of charts. The product of the chart domains is
open, and the target is open in $\mathbb R^m\times\mathbb R^n$.
Concatenating coordinates identifies this model with
$\mathbb R^{m+n}$. $\blacksquare$
