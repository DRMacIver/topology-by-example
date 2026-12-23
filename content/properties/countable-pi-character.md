---
name: Has countable $\pi$-character
role: secondary
cross_ids:
  pi-base: P000244
lean: TopologyByExample.CountablePiCharacter X
lean_invariant: TopologyByExample.CountablePiCharacter.congr
forms:
  noun: countable $\pi$-character
  predicate: has countable $\pi$-character
  negation: does not have countable $\pi$-character
  plural: have countable $\pi$-character
  plural_negation: do not have countable $\pi$-character
---
## Definition

A space has **countable $\pi$-character** if for every point $x$ there
is a countable family of nonempty open sets such that every neighbourhood
of $x$ contains at least one of them. The members of this local $\pi$-base
need not contain $x$.

## Motivation

A local $\pi$-base at a point is a family of nonempty open sets such that every neighbourhood of the point contains one of them. The members need not contain the point. Countable $\pi$-character is thus a weakening of [first countability](../theorems/first-countable-implies-countable-pi-character.md). The [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) has countable $\pi$-character but is not first countable. For spaces that [admit a topological group structure](../theorems/admits-topological-group-structure-countable-pi-character-implies-first-countable.md) the two are equivalent, and in [separable spaces](../theorems/countable-pi-character-separable-implies-countable-pi-weight.md) countable $\pi$-character already gives countable $\pi$-weight.
