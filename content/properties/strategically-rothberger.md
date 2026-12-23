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

In the Rothberger game the second player answers each open cover with a single member, and here that player has a winning strategy. This strengthens the [Rothberger](../theorems/strategically-rothberger-implies-rothberger.md) and the [strategically Menger](../theorems/strategically-rothberger-implies-strategically-menger.md) properties. Every [countable](countable.md) space has it, and a space whose [points are $G_\delta$ sets](../theorems/strategically-rothberger-gdelta-points-implies-countable.md) has it only when it is countable. The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) is an uncountable example.
