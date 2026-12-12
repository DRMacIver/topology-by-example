---
name: ω-Menger
role: secondary
cross_ids:
  pi-base: P000153
lean: TopologyByExample.CoverGames.Wins .omega .fin .sequence X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: ω-Menger
  predicate: is ω-Menger
  negation: is not ω-Menger
  plural: are ω-Menger
  plural_negation: are not ω-Menger
---
## Definition

An $\omega$-cover of $X$ is a family of proper open subsets of $X$
such that every finite subset of $X$ lies in a single member of the family.

A space is **ω-Menger** if for each sequence of $\omega$-covers indexed by
$\mathbb{N}$ one can choose finitely many members from each cover so that
the chosen sets together form an $\omega$-cover.
