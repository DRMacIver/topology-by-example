---
name: ω-Rothberger
role: secondary
cross_ids:
  pi-base: P000150
lean: TopologyByExample.CoverGames.Wins .omega .one .sequence X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: ω-Rothberger
  predicate: is ω-Rothberger
  negation: is not ω-Rothberger
  plural: are ω-Rothberger
  plural_negation: are not ω-Rothberger
---
## Definition

An $\omega$-cover of $X$ is a family of proper open subsets of $X$
such that every finite subset of $X$ lies in a single member of the family.

A space is **ω-Rothberger** if for each sequence of $\omega$-covers indexed by
$\mathbb{N}$ one can choose one member from each cover so that
the chosen sets together form an $\omega$-cover.
