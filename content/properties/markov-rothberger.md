---
name: Markov Rothberger
role: secondary
cross_ids:
  pi-base: P000152
lean: TopologyByExample.CoverGames.Wins .point .one .current X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: Markov Rothberger
  predicate: is Markov Rothberger
  negation: is not Markov Rothberger
  plural: are Markov Rothberger
  plural_negation: are not Markov Rothberger
---
## Definition

An open cover here is a nonempty family of open sets whose union is the whole space.

On each turn $n \in \mathbb{N}$ the first player presents an open cover
and the second player selects one member of it. The second player
wins if the selected sets together form an open cover.

A space is **Markov Rothberger** if the second player has a winning strategy.
The choice may depend only on the turn number and the current cover.
