---
name: strategically Rothberger
role: secondary
cross_ids:
  pi-base: P000151
lean: TopologyByExample.CoverGames.Wins .point .one .history X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: strategically Rothberger
  predicate: is strategically Rothberger
  negation: is not strategically Rothberger
  plural: are strategically Rothberger
  plural_negation: are not strategically Rothberger
---
## Definition

An open cover here is a nonempty family of open sets whose union is the whole space.

On each turn $n \in \mathbb{N}$ the first player presents an open cover
and the second player selects one member of it. The second player
wins if the selected sets together form an open cover.

A space is **strategically Rothberger** if the second player has a winning strategy.
The strategy may use the entire history of the play up to that turn.

## Motivation

The strategically Rothberger property strengthens the [Rothberger](rothberger.md) property by requiring a winning strategy for the second player in the point-open or Rothberger covering game. It lies between the [Markov Rothberger](markov-rothberger.md) property and the non-strategic Rothberger property, and it implies being [strategically Menger](strategically-menger.md). Every [countable](countable.md) space is strategically Rothberger, and the property is a standard benchmark in the theory of topological games and selection principles.
