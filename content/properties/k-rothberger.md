---
name: k-Rothberger
role: secondary
cross_ids:
  pi-base: P000156
lean: TopologyByExample.CoverGames.Wins .compact .one .sequence X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: k-Rothberger
  predicate: is k-Rothberger
  negation: is not k-Rothberger
  plural: are k-Rothberger
  plural_negation: are not k-Rothberger
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ is contained in at least one member of the family.

A space is **k-Rothberger** if for each sequence of $k$-covers indexed by
$\mathbb{N}$ one can choose one member from each cover so that
the chosen sets together form a $k$-cover.

## Motivation

The $k$-Rothberger property is the version of the [Rothberger](rothberger.md) property for $k$-covers: from each $k$-cover in a sequence one member is chosen, and the chosen sets must form a $k$-cover. It lies between [hemicompactness](hemicompact.md) and the [$k$-Menger](../theorems/k-rothberger-implies-k-menger.md) property. For [metrizable](../theorems/k-menger-metrizable-implies-hemicompact.md) spaces all three agree. It does not imply the Rothberger property: the [unit interval](../spaces/unit-interval/index.md) is compact, so it is $k$-Rothberger, but it is not Rothberger.
