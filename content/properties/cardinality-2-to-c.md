---
name: Cardinality equal to $2^{\mathfrak c}$
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000250
lean: Cardinal.mk X = 2 ^ Cardinal.continuum
lean_invariant: TopologyByExample.Homeomorph.powerContinuum_iff
forms:
  noun: cardinality equal to $2^{\mathfrak c}$
  predicate: has cardinality equal to $2^{\mathfrak c}$
  negation: does not have cardinality equal to $2^{\mathfrak c}$
  plural: have cardinality equal to $2^{\mathfrak c}$
  plural_negation: do not have cardinality equal to $2^{\mathfrak c}$
---
## Definition

A space $X$ has **cardinality equal to $2^{\mathfrak c}$** if the cardinality of its underlying set
is equal to that of the power set of the real line.

## Motivation

The cardinal $2^{\mathfrak c}$ is the largest possible size of a separable Hausdorff space, since every [separable Hausdorff space has cardinality at most $2^{\mathfrak c}$](../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md). The bound is attained by the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) and by the [Cantor cube $\{0,1\}^{\mathfrak c}$](../spaces/cantor-cube-continuum/index.md).
