---
name: ω-Lindelöf
role: secondary
cross_ids:
  pi-base: P000149
lean: TopologyByExample.CoverGames.CountableSubcover .omega X
lean_invariant: TopologyByExample.CoverGames.countableSubcover_iff
forms:
  adjective: ω-Lindelöf
  predicate: is ω-Lindelöf
  negation: is not ω-Lindelöf
  plural: are ω-Lindelöf
  plural_negation: are not ω-Lindelöf
---
## Definition

An $\omega$-cover of $X$ is a family of proper open subsets of $X$
such that every finite subset of $X$ is contained in at least one member of the family.

A space is **ω-Lindelöf** if each $\omega$-cover has a countable
subfamily which is itself an $\omega$-cover.

## Motivation

An ω-cover is a cover by proper open subsets in which every finite set lies in some member. The $\omega$-Lindelöf property asks for countable subcovers of the same kind, and is equivalent to [every finite power being Lindelöf](../theorems/omega-lindelof-finite-powers.md). It is therefore stronger than the [Lindelöf](../theorems/omega-lindelof-implies-lindelof.md) property, which is not preserved by finite powers: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is Lindelöf but not $\omega$-Lindelöf. Every space with a [countable network](../theorems/countable-network-implies-omega-lindelof.md) is $\omega$-Lindelöf.
