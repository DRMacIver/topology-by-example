---
name: A compact bound for sequences of sets in k-Menger spaces
kind: general
concerns: {properties: [k-menger, compact]}
status: lean
lean: TopologyByExample.CoverGames.compact_tail_of_k_menger
---
## Statement

Let $X$ be [$k$-Menger](../properties/k-menger.md), $K\subseteq X$
compact, and $S_n\subseteq X$. Suppose for each open set $U$
containing $K$ we have $S_n\subseteq U$ for all sufficiently large
$n$. Then some compact subset of $X$ contains all sufficiently late
$S_n$.

## Proof

Use the [compact filter game](compact-filter-game.md) with the
filter of sets containing all sufficiently late $S_n$. In round
$n$ name $\bigcup_{m\ge n}S_m$. Every open neighbourhood of $K$
contains some such union, so the replies must meet that neighbourhood.
If some union is empty the conclusion is immediate. Otherwise this
wins the game and the filter has a compact member. $\blacksquare$
