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

Being $\omega$-Lindelöf strengthens the [Lindelöf](lindelof.md) property by requiring countable subcovers for finite-set covers rather than point covers. It is equivalent to every finite power $X^n$ being Lindelöf, and in $C_p$-theory it corresponds to countable tightness of the function space $C_p(X)$. It also sits above the selection properties [$\omega$-Menger](omega-menger.md) and [$\omega$-Rothberger](omega-rothberger.md).
