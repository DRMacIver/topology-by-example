---
name: 2-Markov Menger
role: secondary
cross_ids:
  pi-base: P000072
lean: TopologyByExample.CoverGames.Wins .point .fin .two X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: 2-Markov Menger
  predicate: is 2-Markov Menger
  negation: is not 2-Markov Menger
  plural: are 2-Markov Menger
  plural_negation: are not 2-Markov Menger
---
## Definition

An open cover here is a nonempty family of open sets whose union is the whole space.

On each turn $n \in \mathbb{N}$ the first player presents an open cover
and the second player selects finitely many members of it. The second player
wins if the selected sets cover the whole space.

A space is **2-Markov Menger** if the second player has a winning strategy.
The choice may depend only on the turn number, the current cover and, after the first turn, the preceding cover.

## Motivation

The 2-Markov Menger property sits in the hierarchy of limited-information strategies for the Menger cover game, strictly between [Markov Menger](markov-menger.md) and the full [Menger](menger.md) property. Studying how much memory the second player needs distinguishes topological covering strength from game-theoretic complexity: every [$\sigma$-compact](sigma-compact.md) space is Markov Menger, and allowing one additional round of memory yields a genuinely weaker condition that still constrains the space's covering behaviour.
