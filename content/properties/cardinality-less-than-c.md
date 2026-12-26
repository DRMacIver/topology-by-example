---
name: Cardinality less than $\mathfrak{c}$
aliases: []
role: main
counted: false
cross_ids:
  steen-seebach: cardinality-less-than-c
  pi-base: P000058
lean: Cardinal.mk X < Cardinal.continuum
lean_invariant: TopologyByExample.cardinalityLessThanContinuum_iff
forms:
  noun: cardinality less than $\mathfrak{c}$
  predicate: has cardinality less than $\mathfrak{c}$
  negation: does not have cardinality less than $\mathfrak{c}$
  plural: have cardinality less than $\mathfrak{c}$
  plural_negation: do not have cardinality less than $\mathfrak{c}$
---
## Definition

A space $X$ has **cardinality less than $\mathfrak{c}$** if its underlying set has cardinality less than $\mathfrak{c}$. Here $\mathfrak{c}=2^{\aleph_0}$ is the cardinality of the continuum.

## Motivation

A space with fewer than $\mathfrak c$ points cannot be mapped continuously onto a nondegenerate interval, so if it is connected then every continuous real-valued function on it is constant. Every [completely regular space of cardinality less than $\mathfrak c$ is zero-dimensional](../theorems/completely-regular-less-than-continuum-implies-zero-dimensional.md), and every [Hausdorff one is totally path disconnected](../theorems/t2-cardinality-less-than-c-implies-totally-path-disconnected.md). Every [countable](../theorems/countable-implies-cardinality-less-than-c.md) space satisfies the condition, and under the [continuum hypothesis](../axioms/ch.md) there are no others.
