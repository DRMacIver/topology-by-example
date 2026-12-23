---
name: strategically k-Menger
role: secondary
cross_ids:
  pi-base: P000160
lean: TopologyByExample.CoverGames.Wins .compact .fin .history X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: strategically k-Menger
  predicate: is strategically k-Menger
  negation: is not strategically k-Menger
  plural: are strategically k-Menger
  plural_negation: are not strategically k-Menger
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ is contained in at least one member of the family.

On each turn $n \in \mathbb{N}$ the first player presents a $k$-cover
and the second player selects finitely many members of it. The second player
wins if the selected sets together form a $k$-cover.

A space is **strategically k-Menger** if the second player has a winning strategy.
The strategy may use the entire history of the play up to that turn.

## Motivation

In the $k$-Menger game the second player answers each $k$-cover with finitely many of its members, and here that player has a winning strategy. This strengthens the [$k$-Menger](../theorems/strategically-k-menger-implies-k-menger.md) property, which only guarantees a successful selection when the covers are known in advance. It is implied by the [Markov $k$-Menger](../theorems/markov-k-menger-implies-strategically-k-menger.md) property, where the strategy uses only the current cover and the turn number, and it implies the [strategically Menger](../theorems/strategically-k-menger-implies-strategically-menger.md) property for ordinary covers. The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) is strategically but not Markov $k$-Menger.
