---
name: Markov k-Menger
role: secondary
cross_ids:
  pi-base: P000161
lean: TopologyByExample.CoverGames.Wins .compact .fin .current X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: Markov k-Menger
  predicate: is Markov k-Menger
  negation: is not Markov k-Menger
  plural: are Markov k-Menger
  plural_negation: are not Markov k-Menger
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ is contained in at least one member of the family.

On each turn $n \in \mathbb{N}$ the first player presents a $k$-cover
and the second player selects finitely many members of it. The second player
wins if the selected sets together form a $k$-cover.

A space is **Markov k-Menger** if the second player has a winning strategy.
The choice may depend only on the turn number and the current cover.

## Motivation

In the $k$-Menger game the second player answers each $k$-cover with finitely many of its members. Here that player has a winning strategy that uses only the current cover and the turn number. This implies that the player has a [winning strategy using the whole history](../theorems/markov-k-menger-implies-strategically-k-menger.md), and it implies the [Markov Menger](../theorems/markov-k-menger-implies-markov-menger.md) property for ordinary covers. For [regular](../theorems/regular-markov-k-menger-implies-hemicompact.md) spaces it is equivalent to [hemicompactness](hemicompact.md), which always implies it.
