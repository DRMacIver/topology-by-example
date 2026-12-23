---
name: Rothberger
role: secondary
cross_ids:
  pi-base: P000068
lean: TopologyByExample.CoverGames.Wins .point .one .sequence X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: Rothberger
  predicate: is Rothberger
  negation: is not Rothberger
  plural: are Rothberger
  plural_negation: are not Rothberger
---
## Definition

An open cover here is a nonempty family of open sets whose union is the whole space.

A space is **Rothberger** if for each sequence of open covers indexed by
$\mathbb{N}$ one can choose one member from each cover so that
the chosen sets together form an open cover.

## Motivation

The Rothberger property selects one member from each of a sequence of open covers so that the selected sets together cover the space. It strengthens the [Menger](../theorems/rothberger-implies-menger.md) property, where finitely many members may be selected, and it is a smallness condition: every [continuous image of a Rothberger space in a metric space has strong measure zero](../theorems/rothberger-strong-measure-zero.md). Every [countable](countable.md) space, such as the [rationals](../spaces/rationals/index.md), is Rothberger, while the [real line](../spaces/real-line/index.md) is Menger but not Rothberger.
