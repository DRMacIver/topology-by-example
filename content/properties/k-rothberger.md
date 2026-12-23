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

The k-Rothberger property is the compact-set analogue of the
[Rothberger](rothberger.md) property: instead of choosing one open set from
each cover to cover all points, one chooses one open set from each $k$-cover so
that every compact subset is contained in one of the chosen sets. It arises in
function-space theory, where covering properties of $X$ by $k$-covers
correspond to local convergence properties of $C_k(X)$, the space of continuous
real-valued functions on $X$ with the compact-open topology. Every
[hemicompact](hemicompact.md) space is k-Rothberger (via
[Markov k-Rothberger](../theorems/hemicompact-implies-markov-k-rothberger.md)
and [strategically k-Rothberger](../theorems/strategically-k-rothberger-implies-k-rothberger.md)),
and every k-Rothberger space is [k-Menger](../theorems/k-rothberger-implies-k-menger.md).
Among [metrizable](metrizable.md) spaces even [k-Menger spaces are hemicompact](../theorems/k-menger-metrizable-implies-hemicompact.md),
so k-Rothberger only separates from hemicompactness outside metrizable spaces.
