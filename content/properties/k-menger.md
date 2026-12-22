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

The $k$-Menger property is the $k$-cover analogue of the [Menger](menger.md) property, replacing ordinary open covers with covers that capture every compact subset in a single member. It is a central selection principle in the study of function spaces endowed with the compact-open topology and lies between [hemicompact](hemicompact.md) and [$k$-Lindelöf](k-lindelof.md) spaces. Comparing $k$-Menger spaces with Menger and [$\sigma$-compact](sigma-compact.md) spaces illustrates how compact-subset covering behaviour diverges from point-covering behaviour.
