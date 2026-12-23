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

Countable $\pi$-weight sits strictly between [second-countability](second-countable.md) and [separability](separable.md): every countable base is a $\pi$-base, and picking one point from each member of a countable $\pi$-base yields a countable dense set. It also implies [countable $\pi$-character](countable-pi-character.md). In contrast to second-countability, countable $\pi$-weight is preserved by dense subspaces and by taking the Stone–Čech compactification of a space with a countable $\pi$-base of isolated points, making it a useful invariant for non-metrizable separable spaces.
