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

In the Menger game the second player answers each open cover with finitely many of its members. This property asks how little of the past that player has to remember: here the current cover, the preceding one and the turn number suffice. It lies between [Markov Menger](markov-menger.md), where the preceding cover may not be used, and [strategically Menger](../theorems/2-markov-menger-implies-strategically-menger.md), where the whole history may be used. The [one-point Lindelöfication of a discrete space of size $\aleph_1$](../spaces/fortissimo-aleph-one/index.md) shows that remembering one more cover can help.
