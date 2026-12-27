---
name: 'Selective pseudocompactness in products with a totally countably compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.selectively-pseudocompact, ~arg2.totally-countably-compact, result.selectively-pseudocompact]
exchange: true
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.prod_totally
---
## Statement

If $X$ is [selectively pseudocompact](../properties/selectively-pseudocompact.md)
and $Y$ is [totally countably compact](../properties/totally-countably-compact.md),
then $X\times Y$ is selectively pseudocompact.
The same holds with the factors exchanged.

## Proof

Refine the given nonempty open sets to nonempty open rectangles
$U_n\times V_n$. Choose $y_n\in V_n$, then a subsequence $(y_{n_k})$ in a
compact set $K$. Choose $x_{n_k}\in U_{n_k}$ with a cluster point $x$.
The [compactness argument for pairs](product-countably-compact-totally-countably-compact.md)
gives $y\in K$ such that $(x,y)$ is a cluster point of these pairs.
The remaining first coordinates may be chosen arbitrarily. $\blacksquare$
