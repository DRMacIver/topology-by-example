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
such that every compact subset of $X$ lies in a single member of the family.

A space is **k-Rothberger** if for each sequence of $k$-covers indexed by
$\mathbb{N}$ one can choose one member from each cover so that
the chosen sets together form a $k$-cover.
