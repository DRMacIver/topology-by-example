---
name: k-Menger
role: secondary
cross_ids:
  pi-base: P000159
lean: TopologyByExample.CoverGames.Wins .compact .fin .sequence X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: k-Menger
  predicate: is k-Menger
  negation: is not k-Menger
  plural: are k-Menger
  plural_negation: are not k-Menger
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ is contained in at least one member of the family.

A space is **k-Menger** if for each sequence of $k$-covers indexed by
$\mathbb{N}$ one can choose finitely many members from each cover so that
the chosen sets together form a $k$-cover.

## Motivation

The $k$-Menger property is the version of the [Menger](../theorems/k-menger-implies-menger.md) property for $k$-covers, in which every compact set must lie in a single member. It lies between [hemicompactness](hemicompact.md) and the [$k$-Lindelöf](../theorems/k-menger-implies-k-lindelof.md) property. The [rationals](../spaces/rationals/index.md) are Menger and $k$-Lindelöf but not $k$-Menger. For [metrizable](../theorems/k-menger-metrizable-implies-hemicompact.md) spaces the property is equivalent to hemicompactness.
