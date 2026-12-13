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
such that every compact subset of $X$ lies in a single member of the family.

On each turn $n \in \mathbb{N}$ the first player presents a $k$-cover
and the second player selects finitely many members of it. The second player
wins if the selected sets together form a $k$-cover.

A space is **Markov k-Menger** if the second player has a winning strategy.
The choice may depend only on the turn number and the current cover.
