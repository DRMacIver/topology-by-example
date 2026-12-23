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

This bound extends [separability](../theorems/separable-implies-density-at-most-c.md) from countable dense sets to dense sets of size $\mathfrak c$. It holds in every space of [cardinality at most $\mathfrak c$](../theorems/cardinality-at-most-c-implies-density-at-most-c.md) and in every space of [weight at most $\mathfrak c$](../theorems/weight-at-most-c-implies-density-at-most-c.md). A small dense set still limits a Hausdorff space: a [Hausdorff space](t2.md) with density at most $\mathfrak c$ has [cardinality below every measurable cardinal](../theorems/semi-hausdorff-density-at-most-c-implies-below-measurable.md).
