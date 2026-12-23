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

The Menger property is one of the foundational selection principles in general topology, interpolating between [$\sigma$-compactness](sigma-compact.md) and the Lindelöf property. It is strictly weaker than [Rothberger](rothberger.md) and [strategically Menger](strategically-menger.md), and by Hurewicz's theorem it is characterised game-theoretically by the absence of a winning strategy for the first player in the Menger game. Menger spaces play a central role in set-theoretic topology, where their preservation under products and their relation to $\sigma$-compactness depend delicately on cardinal invariants of the continuum.
