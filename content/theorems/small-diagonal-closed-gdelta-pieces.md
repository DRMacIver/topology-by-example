---
name: Small diagonals on a closed $G_\delta$ and its complement
kind: general
concerns: {properties: [small-diagonal]}
status: lean
lean: TopologyByExample.SmallDiagonal.of_closed_gdelta
---
## Statement

Let $F$ be a closed $G_\delta$ subset of a space $X$.
If $F$ and $X\setminus F$ both have a
[small diagonal](../properties/small-diagonal.md), then so does $X$.

## Proof

Write the complement of $F$ as an increasing union of closed sets
$K_n$ by taking finite unions of complements of the open sets
defining $F$. Each $K_n$ [inherits a small diagonal](small-diagonal-injections.md)
from $X\setminus F$.

Given an uncountable family of pairs off the diagonal, uncountably
many lie in one of the sets
$$
F^2,\qquad K_n^2,\qquad F\times K_n,\qquad K_n\times F.
$$
All these sets are closed. The two mixed products miss the
diagonal, so in either mixed case the selected pairs already
suffice. In either square use the small diagonal of the
corresponding subspace. Since the square is closed, the closure
of the resulting family in $X^2$ still misses the diagonal.
$\blacksquare$
