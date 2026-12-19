---
name: Eventual coverage of each compact set in the $k$-Menger game
kind: general
concerns:
  properties: [strategically-k-menger, k-menger]
status: lean
lean: TopologyByExample.CoverGames.eventual_compact_selection
---
## Statement

Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md).
For any sequence $(\mathcal U_n)$ of $k$-covers there are finite
$\mathcal V_n\subseteq\mathcal U_n$ such that, for every compact
$K\subseteq X$, some member of $\mathcal V_n$ contains $K$ for
every sufficiently large $n$.

## Proof

Fix a winning strategy for the second player. For $\mathcal V_n$
take the union of its replies to $\mathcal U_n$ after every history
of at most $n$ earlier moves from $\mathcal U_0,\ldots,\mathcal U_n$
in which the strategy was followed. There are only finitely many
such histories and each reply is finite.

If this fails for a compact $K$, play the covers at the infinitely
many failing indices in increasing order. At each round with index
$n$ the actual reply is included in $\mathcal V_n$, since there have
been at most $n$ earlier moves, all of smaller index. No selected
open set then contains $K$, contradicting the winning strategy. $\blacksquare$
