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

## Motivation

In the Rothberger game the second player answers each open cover with a single member. Here that player has a winning strategy that uses only the current cover and the turn number. In a [countable](../theorems/countable-implies-markov-rothberger.md) space the player can cover one point in each turn, and for [T₁](../theorems/t1-markov-rothberger-implies-countable.md) spaces there are no other examples. The property implies being [Markov Menger](../theorems/markov-rothberger-implies-markov-menger.md) and [strategically Rothberger](../theorems/markov-rothberger-implies-strategically-rothberger.md). An uncountable [indiscrete](../spaces/indiscrete-reals/index.md) space shows that T₁ cannot be omitted.
