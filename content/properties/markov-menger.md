---
name: Markov Menger
role: secondary
cross_ids:
  pi-base: P000070
lean: TopologyByExample.CoverGames.Wins .point .fin .current X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: Markov Menger
  predicate: is Markov Menger
  negation: is not Markov Menger
  plural: are Markov Menger
  plural_negation: are not Markov Menger
---
## Definition

An open cover here is a nonempty family of open sets whose union is the whole space.

On each turn $n \in \mathbb{N}$ the first player presents an open cover
and the second player selects finitely many members of it. The second player
wins if the selected sets cover the whole space.

A space is **Markov Menger** if the second player has a winning strategy.
The choice may depend only on the turn number and the current cover.
