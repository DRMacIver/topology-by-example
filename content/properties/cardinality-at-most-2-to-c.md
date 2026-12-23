---
name: Cardinality at most $2^{\mathfrak{c}}$
aliases: []
role: main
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

The bound $|X| \le 2^{\mathfrak{c}}$ is a fundamental cardinal invariant inequality in general topology: every [separable](separable.md) [$T_2$](t2.md) space has cardinality at most $2^{\mathfrak{c}}$, because distinct points have distinct neighbourhood traces on a countable dense subset. It sits above [cardinality at most $\mathfrak{c}$](cardinality-at-most-c.md) and [cardinality less than $2^{\mathfrak{c}}$](cardinality-less-than-2-to-c.md), and below [cardinality below every measurable cardinal](below-measurable.md). Recording this bound separates spaces that can potentially be separable Hausdorff from larger spaces that cannot.
