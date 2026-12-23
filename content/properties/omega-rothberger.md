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
such that every finite subset of $X$ is contained in at least one member of the family.

A space is **ω-Rothberger** if for each sequence of $\omega$-covers indexed by
$\mathbb{N}$ one can choose one member from each cover so that
the chosen sets together form an $\omega$-cover.

## Motivation

Being $\omega$-Rothberger is the $\omega$-cover version of the [Rothberger](rothberger.md) property, and is equivalent to every finite power $X^n$ being Rothberger. It is stronger than both [Rothberger](rothberger.md) and [$\omega$-Menger](omega-menger.md). In $C_p$-theory it corresponds to strong countable fan-tightness of the function space $C_p(X)$.
