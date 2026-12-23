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

## Motivation

The Markov Menger property is the memoryless game-theoretic strengthening of the [Menger](menger.md) property, asking that the second player can win the Menger game using only the turn number and the current open cover. It is strictly stronger than being [strategically Menger](strategically-menger.md), and for regular spaces it is closely related to being [$\sigma$-compact](sigma-compact.md): every $\sigma$-compact space is Markov Menger, whereas general Menger spaces need not be. It therefore marks a sharp boundary between $\sigma$-compactness and the broader class of Menger spaces.
