---
name: strategically Menger
role: secondary
cross_ids:
  pi-base: P000069
lean: TopologyByExample.CoverGames.Wins .point .fin .history X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: strategically Menger
  predicate: is strategically Menger
  negation: is not strategically Menger
  plural: are strategically Menger
  plural_negation: are not strategically Menger
---
## Definition

An open cover here is a nonempty family of open sets whose union is the whole space.

On each turn $n \in \mathbb{N}$ the first player presents an open cover
and the second player selects finitely many members of it. The second player
wins if the selected sets cover the whole space.

A space is **strategically Menger** if the second player has a winning strategy.
The strategy may use the entire history of the play up to that turn.

## Motivation

The strategically Menger property is the game-theoretic version of the [Menger](menger.md) covering property, sitting between being [$\sigma$-compact](sigma-compact.md) (or [Markov Menger](markov-menger.md)) and being Menger. Every [strategically Rothberger](strategically-rothberger.md) space is strategically Menger, and for metrizable spaces the strategically Menger property is equivalent to being $\sigma$-compact. Studying the Menger game clarifies when the Menger property is preserved by products and how much memory a winning strategy requires.
