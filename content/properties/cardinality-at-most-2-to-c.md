---
name: Cardinality at most $2^{\mathfrak{c}}$
aliases: []
role: main
counted: false
cross_ids:
  steen-seebach: cardinality-at-most-2-to-c
  pi-base: P000059
lean: Cardinal.mk X ≤ 2 ^ Cardinal.continuum
lean_invariant: TopologyByExample.cardinalityAtMostTwoToContinuum_iff
forms:
  noun: cardinality at most $2^{\mathfrak{c}}$
  predicate: has cardinality at most $2^{\mathfrak{c}}$
  negation: does not have cardinality at most $2^{\mathfrak{c}}$
  plural: have cardinality at most $2^{\mathfrak{c}}$
  plural_negation: do not have cardinality at most $2^{\mathfrak{c}}$
---
## Definition

A space $X$ has **cardinality at most $2^{\mathfrak{c}}$** if its underlying set has cardinality at most $2^{\mathfrak{c}}$. Here $\mathfrak{c}=2^{\aleph_0}$ is the cardinality of the continuum.

## Motivation

This is the bound that separability imposes on Hausdorff spaces: every [separable Hausdorff space has cardinality at most $2^{\mathfrak c}$](../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md), because distinct points have different neighbourhood traces on a countable dense set. It lies above [cardinality at most $\mathfrak c$](../theorems/cardinality-at-most-c-implies-cardinality-at-most-2-to-c.md) and below [cardinality below every measurable cardinal](../theorems/cardinality-at-most-2-to-c-implies-below-measurable.md). The [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) attains it.
