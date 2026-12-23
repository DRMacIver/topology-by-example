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
such that every finite subset of $X$ is contained in at least one member of the family.

A space is **ω-Menger** if for each sequence of $\omega$-covers indexed by
$\mathbb{N}$ one can choose finitely many members from each cover so that
the chosen sets together form an $\omega$-cover.

## Motivation

The $\omega$-Menger property is the version of the [Menger](../theorems/omega-menger-implies-menger.md) property for ω-covers, in which every finite set must lie in a single member. It holds in every [σ-compact](../theorems/sigma-compact-implies-omega-menger.md) space, and it implies the [$\omega$-Lindelöf](../theorems/omega-menger-implies-omega-lindelof.md) property. The [Baire space $\mathbb N^{\mathbb N}$](../spaces/baire-space/index.md) is $\omega$-Lindelöf but not $\omega$-Menger. Selecting single sets instead of finite families gives the stronger [$\omega$-Rothberger](../theorems/omega-rothberger-implies-omega-menger.md) property.
