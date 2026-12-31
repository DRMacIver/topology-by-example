---
name: 'In a $k$-Menger space a sequence of sets that is eventually in every neighbourhood of a compact set has a tail contained in a compact set'
kind: general
concerns: {properties: [k-menger, compact]}
status: lean
lean: TopologyByExample.CoverGames.compact_tail_of_k_menger
---
## Statement

Let $X$ be a [$k$-Menger](../properties/k-menger.md) space, let $K\subseteq X$
be [compact](../properties/compact.md) and let $S_n\subseteq X$ for
$n\in\mathbb N$. Suppose that for each open set $U\supseteq K$ we have
$S_n\subseteq U$ for all sufficiently large $n$. Then some compact subset
of $X$ contains $S_n$ for all sufficiently large $n$.

## Proof

Use the [compact filter game](compact-filter-game.md) with the
filter of sets containing all sufficiently late $S_n$. In round
$n$ name $\bigcup_{m\ge n}S_m$. Every open neighbourhood of $K$
contains some such union, so the replies must meet that neighbourhood.
If some union is empty the conclusion is immediate. Otherwise this
wins the game and the filter has a compact member. $\blacksquare$
