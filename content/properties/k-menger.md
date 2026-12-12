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
such that every compact subset of $X$ lies in a single member of the family.

A space is **k-Menger** if for each sequence of $k$-covers indexed by
$\mathbb{N}$ one can choose finitely many members from each cover so that
the chosen sets together form a $k$-cover.
