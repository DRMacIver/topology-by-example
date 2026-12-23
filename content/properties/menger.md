---
name: Menger
role: secondary
cross_ids:
  pi-base: P000066
lean: TopologyByExample.CoverGames.Wins .point .fin .sequence X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: Menger
  predicate: is Menger
  negation: is not Menger
  plural: are Menger
  plural_negation: are not Menger
---
## Definition

An open cover here is a nonempty family of open sets whose union is the whole space.

A space is **Menger** if for each sequence of open covers indexed by
$\mathbb{N}$ one can choose finitely many members from each cover so that
the chosen sets cover the whole space.

## Motivation

The Menger property selects finitely many members from each of a sequence of open covers so that the selected sets together cover the space. It lies between [σ-compactness](sigma-compact.md) and the [Lindelöf](../theorems/menger-implies-lindelof.md) property. The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) is Menger but not σ-compact, and the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is Lindelöf but not Menger. Selecting a single set from each cover gives the stronger [Rothberger](../theorems/rothberger-implies-menger.md) property.
