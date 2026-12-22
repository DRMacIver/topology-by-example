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

Countable $\pi$-character is a local weakening of [first-countability](first-countable.md) in which the approximating open sets need not contain the point itself. Every first-countable space and every space with [countable $\pi$-weight](countable-pi-weight.md) has countable $\pi$-character. It is often strong enough to control convergence and cardinal invariants in compact and homogeneous spaces where first-countability fails.
