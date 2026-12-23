---
name: Cardinality at most $\mathfrak{c}$
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000163
lean: Cardinal.mk X ≤ Cardinal.continuum
lean_invariant: TopologyByExample.cardinalityAtMostContinuum_iff
forms:
  noun: cardinality at most $\mathfrak{c}$
  predicate: has cardinality at most $\mathfrak{c}$
  negation: does not have cardinality at most $\mathfrak{c}$
  plural: have cardinality at most $\mathfrak{c}$
  plural_negation: do not have cardinality at most $\mathfrak{c}$
---
## Definition

A space $X$ has **cardinality at most $\mathfrak{c}$** if its underlying set
has cardinality at most $\mathfrak{c} = 2^{\aleph_0}$, the cardinality of the
continuum.

## Motivation

Many countability conditions limit a space to the size of the real line. The bound $|X| \le \mathfrak c$ holds in every [second countable T₀ space](../theorems/second-countable-t0-implies-cardinality-at-most-c.md), in every [T₀ space with a countable network](../theorems/countable-network-t0-implies-cardinality-at-most-c.md), and in every [compact space whose points are $G_\delta$ sets](../theorems/compact-gdelta-points-implies-cardinality-at-most-c.md). Separability alone is not enough, even for compact Hausdorff spaces: the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) has cardinality $2^{\mathfrak c}$.
