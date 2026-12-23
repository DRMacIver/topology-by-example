---
name: Has countable $\pi$-weight
role: secondary
cross_ids:
  pi-base: P000243
lean: TopologyByExample.CountablePiWeight X
lean_invariant: TopologyByExample.CountablePiWeight.congr
forms:
  noun: countable $\pi$-weight
  predicate: has countable $\pi$-weight
  negation: does not have countable $\pi$-weight
  plural: have countable $\pi$-weight
  plural_negation: do not have countable $\pi$-weight
---
## Definition

A space has **countable $\pi$-weight** if some countable family of
nonempty open sets refines every nonempty open set from within. That is,
each nonempty open set contains a member of the family. Such a family
is called a **$\pi$-base**.

## Motivation

A $\pi$-base is a family of nonempty open sets such that every nonempty open set contains one of them. Having a countable one lies between [second countability](../theorems/second-countable-implies-countable-pi-weight.md) and [separability](../theorems/countable-pi-weight-implies-separable.md), and differs from both: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) has countable $\pi$-weight but no countable base, and the [cofinite topology on the reals](../spaces/cofinite-reals/index.md) is separable without having countable $\pi$-weight. The gap to separability is local: a separable space with [countable $\pi$-character](../theorems/countable-pi-character-separable-implies-countable-pi-weight.md) has countable $\pi$-weight.
