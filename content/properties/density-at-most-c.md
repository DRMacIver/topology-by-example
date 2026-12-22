---
name: Has density at most continuum
role: secondary
cross_ids:
  pi-base: P000209
lean: TopologyByExample.Cardinals.density X ≤ Cardinal.continuum
lean_invariant: TopologyByExample.SmallDensity.congr
forms:
  noun: density at most continuum
  predicate: has density at most continuum
  negation: does not have density at most continuum
  plural: have density at most continuum
  plural_negation: do not have density at most continuum
---
## Definition

A space has **density at most continuum** if it has a dense subset of
cardinality at most $\mathfrak c$.

## Motivation

Having density at most $\mathfrak c$ is the next natural cardinal bound beyond [separability](separable.md) (density at most $\aleph_0$). By the Hewitt–Marczewski–Pondiczery theorem, any product of at most $2^{\mathfrak c}$ spaces of density at most $\mathfrak c$ again has density at most $\mathfrak c$, and many standard non-separable spaces—such as $\mathbb{R}$ with the discrete topology or spaces of size $\mathfrak c$—satisfy this bound. It serves as a coarse size threshold when separating separable spaces from truly large spaces.
