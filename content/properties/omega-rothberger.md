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

The $\omega$-Rothberger property is the version of the [Rothberger](../theorems/omega-rothberger-implies-rothberger.md) property for ω-covers, in which every finite set must lie in a single member. It holds in every [countable](../theorems/countable-implies-omega-rothberger.md) space and in every [strategically Rothberger](../theorems/strategically-rothberger-implies-omega-rothberger.md) one, and it implies the [$\omega$-Menger](../theorems/omega-rothberger-implies-omega-menger.md) property. The [real line](../spaces/real-line/index.md) is $\omega$-Menger but not $\omega$-Rothberger.
