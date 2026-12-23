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

In the Menger game the second player answers each open cover with finitely many of its members. Here that player has a winning strategy that uses only the current cover and the turn number. In a [σ-compact](sigma-compact.md) space this is easy, since one compact piece can be covered in each turn, and for [regular](../theorems/regular-markov-menger-implies-sigma-compact.md) spaces the converse holds. In general the property is equivalent to [σ-relative compactness](../theorems/sigma-relatively-compact-implies-markov-menger.md). The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) is Menger but not Markov Menger.
