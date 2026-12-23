---
name: Cardinality equal to $\mathfrak{c}$
aliases: []
role: main
counted: false
cross_ids:
  steen-seebach: cardinality-c
  pi-base: P000065
lean: Cardinal.mk X = Cardinal.continuum
lean_invariant: TopologyByExample.cardinalityContinuum_iff
forms:
  noun: cardinality equal to $\mathfrak{c}$
  predicate: has cardinality equal to $\mathfrak{c}$
  negation: does not have cardinality equal to $\mathfrak{c}$
  plural: have cardinality equal to $\mathfrak{c}$
  plural_negation: do not have cardinality equal to $\mathfrak{c}$
---
## Definition

A space $X$ has **cardinality equal to $\mathfrak{c}$** if its underlying set has cardinality equal to $\mathfrak{c}$. Here $\mathfrak{c}=2^{\aleph_0}$ is the cardinality of the continuum.

## Motivation

The cardinal $\mathfrak c$ is the size of the [real line](../spaces/real-line/index.md), the [Cantor set](../spaces/cantor-set/index.md) and the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md), and of many other spaces met in analysis. Every [second countable](second-countable.md) T₀ space has at most this many points. Under completeness it is also a lower bound: a completely metrizable space that is not [scattered](../theorems/completely-metrizable-not-scattered-implies-not-cardinality-less-than-c.md) has at least $\mathfrak c$ points.
