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

Being $\omega$-Menger is the $\omega$-cover counterpart of the [Menger](menger.md) property and is equivalent to every finite power $X^n$ being Menger. It lies strictly between [$\omega$-Rothberger](omega-rothberger.md) and [$\omega$-Lindelöf](omega-lindelof.md), and plays a central role in selection principles and $C_p$-theory, where it characterises Arhangel'skii's fan-tightness properties of $C_p(X)$.
