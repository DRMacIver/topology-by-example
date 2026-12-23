---
name: Cardinality equal to $\aleph_1$
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000114
lean: Cardinal.mk X = Cardinal.aleph 1
lean_invariant: TopologyByExample.CardinalityAlephOne.invariant
forms:
  noun: cardinality equal to $\aleph_1$
  predicate: has cardinality equal to $\aleph_1$
  negation: does not have cardinality equal to $\aleph_1$
  plural: have cardinality equal to $\aleph_1$
  plural_negation: do not have cardinality equal to $\aleph_1$
---
## Definition

A space $X$ has **cardinality equal to $\aleph_1$** if its underlying set has
the least uncountable cardinality, that of the set $\omega_1$ of countable ordinals.

## Motivation

The cardinal $\aleph_1$ is the smallest uncountable one, so spaces of this size are the smallest that are not [countable](countable.md). The [ordinal space $\omega_1$](../spaces/omega-one/index.md) and its [one-point extension](../spaces/omega-one-plus-one/index.md) are the basic examples. Every space of cardinality $\aleph_1$ has [cardinality at most $\mathfrak c$](../theorems/cardinality-aleph-one-implies-cardinality-at-most-c.md). Whether the [real line](../spaces/real-line/index.md) also has cardinality $\aleph_1$ is the [continuum hypothesis](../axioms/ch.md), which ZFC does not decide.
