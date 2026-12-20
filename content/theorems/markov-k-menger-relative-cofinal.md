---
name: Relatively compact sets cofinal among compact subsets
kind: general
concerns:
  properties: [markov-k-menger, sigma-relatively-compact, hemicompact]
status: lean
lean: TopologyByExample.CoverGames.relative_cofinal
---
## Statement

In a [Markov $k$-Menger](../properties/markov-k-menger.md) space $X$
there are sets $A_n$ such that every compact set lies in some $A_n$
and every open cover of $X$ has a finite subfamily covering $A_n$
for each $n$.

## Proof

Fix a winning Markov strategy. Let $A_n$ be the intersection, over
all $k$-covers, of the unions of the strategy's responses on turn $n$.
If a compact set $K$ lay in none of the $A_n$, on each turn we could
choose a cover for which the response misses a point of $K$. Since the
response depends only on the turn and that cover, the resulting play
would leave $K$ contained in no chosen open set.

Given an open cover of $X$ without a finite subcover, its finite unions
form a $k$-cover. Feed it to the strategy on turn $n$. The finitely
many unions chosen cover $A_n$, and together use only finitely many
members of the original cover. A finite subcover of $X$, when one
exists, already covers every $A_n$. $\blacksquare$
