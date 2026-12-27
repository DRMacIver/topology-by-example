---
name: 'Countable pracompactness in products with a totally countably compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.countably-pracompact, ~arg2.totally-countably-compact, result.countably-pracompact]
exchange: true
status: lean
lean: TopologyByExample.CountablyPracompactSpace.prod_totally
---
## Statement

If $X$ is [countably pracompact](../properties/countably-pracompact.md)
and $Y$ is [totally countably compact](../properties/totally-countably-compact.md),
then $X\times Y$ is countably pracompact.
The same holds with the factors exchanged.

## Proof

Choose a dense $D\subseteq X$ such that every sequence in $D$ has
a cluster point in $X$. Use the dense subset $D\times Y$ in the product.
Given a sequence there, pass to a subsequence whose second coordinates
lie in a compact set $K$. Its first coordinates have a cluster point $x$.
As in the [countably compact product theorem](product-countably-compact-totally-countably-compact.md),
compactness of $K$ gives $y\in K$ such that $(x,y)$ is a cluster point of
the pairs and hence of the original sequence. $\blacksquare$
