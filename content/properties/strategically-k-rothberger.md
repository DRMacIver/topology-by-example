---
name: strategically k-Rothberger
role: secondary
cross_ids:
  pi-base: P000157
lean: TopologyByExample.CoverGames.Wins .compact .one .history X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: strategically k-Rothberger
  predicate: is strategically k-Rothberger
  negation: is not strategically k-Rothberger
  plural: are strategically k-Rothberger
  plural_negation: are not strategically k-Rothberger
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ is contained in at least one member of the family.

On each turn $n \in \mathbb{N}$ the first player presents a $k$-cover
and the second player selects one member of it. The second player
wins if the selected sets together form a $k$-cover.

A space is **strategically k-Rothberger** if the second player has a winning strategy.
The strategy may use the entire history of the play up to that turn.

## Motivation

In the $k$-Rothberger game the second player answers each $k$-cover with a single member, and here that player has a winning strategy. This strengthens the [$k$-Rothberger](../theorems/strategically-k-rothberger-implies-k-rothberger.md) property and implies the [strategically $k$-Menger](../theorems/strategically-k-rothberger-implies-strategically-k-menger.md) one. It is implied by the [Markov $k$-Rothberger](../theorems/markov-k-rothberger-implies-strategically-k-rothberger.md) property, that is, by [hemicompactness](hemicompact.md). The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) shows that it is weaker than hemicompactness.
