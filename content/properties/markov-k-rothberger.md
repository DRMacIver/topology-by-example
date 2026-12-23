---
name: Markov k-Rothberger
role: secondary
cross_ids:
  pi-base: P000158
lean: TopologyByExample.CoverGames.Wins .compact .one .current X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: Markov k-Rothberger
  predicate: is Markov k-Rothberger
  negation: is not Markov k-Rothberger
  plural: are Markov k-Rothberger
  plural_negation: are not Markov k-Rothberger
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ is contained in at least one member of the family.

On each turn $n \in \mathbb{N}$ the first player presents a $k$-cover
and the second player selects one member of it. The second player
wins if the selected sets together form a $k$-cover.

A space is **Markov k-Rothberger** if the second player has a winning strategy.
The choice may depend only on the turn number and the current cover.

## Motivation

In the $k$-Rothberger game the second player answers each $k$-cover with a single member. Having a winning strategy that uses only the current cover and the turn number turns out to be the same as [hemicompactness](../theorems/markov-k-rothberger-implies-hemicompact.md): given a countable family of compact sets that absorbs every compact set, the player covers one of them in each turn. The property implies the versions where finitely many sets may be chosen, [Markov $k$-Menger](../theorems/markov-k-rothberger-implies-markov-k-menger.md), and where the whole history may be used, [strategically $k$-Rothberger](../theorems/markov-k-rothberger-implies-strategically-k-rothberger.md).
