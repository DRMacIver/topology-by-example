---
name: 'Selective pseudocompactness in products with a selectively sequentially pseudocompact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.selectively-pseudocompact, ~arg2.selectively-sequentially-pseudocompact, result.selectively-pseudocompact]
exchange: true
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.prod_selectivelySequentially
---
## Statement

If $X$ is [selectively pseudocompact](../properties/selectively-pseudocompact.md)
and $Y$ is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md),
then $X\times Y$ is selectively pseudocompact.
The same holds with the factors exchanged.

## Proof

Inside each given nonempty open set take a nonempty open rectangle
$U_n\times V_n$. Choose $y_n\in V_n$ with a subsequence $(y_{n_k})$
converging to $y$. Choose $x_{n_k}\in U_{n_k}$ with a cluster point $x$
and fill in the remaining first coordinates arbitrarily. For each basic
neighbourhood $A\times B$ of $(x,y)$, infinitely many $k$ give
$x_{n_k}\in A$, and all sufficiently large $k$ give $y_{n_k}\in B$.
Hence $(x,y)$ is a cluster point of the selected pairs. $\blacksquare$
