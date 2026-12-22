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

The Rothberger property is a strong covering selection principle that captures
a topological notion of smallness: in metrizable spaces it implies strong
measure zero, and in general it strengthens the [Menger](../theorems/rothberger-implies-menger.md)
property by allowing only one set, rather than finitely many, to be chosen from
each cover. Every countable space (such as [the rationals](../spaces/rationals/index.md))
is Rothberger, while the existence of uncountable Rothberger subspaces of the
real line is independent of ZFC (the Borel conjecture asserts that every strong
measure zero set of reals is countable). It is also closely tied to
infinite two-player covering games, where the existence of a winning strategy
characterises stronger variants.
