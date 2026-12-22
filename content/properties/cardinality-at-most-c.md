---
name: Cardinality at most $\mathfrak{c}$
aliases: []
role: secondary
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

The bound $|X| \le \mathfrak{c}$ is a classic cardinal inequality shared by all [second countable](second-countable.md) [$T_0$](t0.md) spaces, all [separable](separable.md) [first countable](first-countable.md) [$T_2$](t2.md) spaces, and all [separable](separable.md) [metrizable](metrizable.md) spaces. It sits between [countable](countable.md) (or [cardinality less than $\mathfrak{c}$](cardinality-less-than-c.md)) and [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md), capturing the size of the real line and most classical metric and manifold examples. Checking this bound immediately rules out first countable or second countable structures on larger spaces such as $\beta\mathbb{N}$.
