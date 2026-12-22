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

The Markov Rothberger property is the memoryless game-theoretic strengthening of the [Rothberger](rothberger.md) property, requiring the second player to cover the space by picking a single open set per round using only the turn number and the current cover. It implies both [Markov Menger](markov-menger.md) and [strategically Rothberger](strategically-rothberger.md), and is itself implied by being [countable](countable.md) (more generally, by having a countable cover by finite or indiscrete pieces). In selection-principle theory it serves as a strong upper bound that separates countable-like spaces from uncountable Rothberger spaces.
