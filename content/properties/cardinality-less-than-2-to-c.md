---
name: Cardinality less than $2^{\mathfrak c}$
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000251
lean: Cardinal.mk X < 2 ^ Cardinal.continuum
lean_invariant: TopologyByExample.Homeomorph.ltPowerContinuum_iff
forms:
  noun: cardinality less than $2^{\mathfrak c}$
  predicate: has cardinality less than $2^{\mathfrak c}$
  negation: does not have cardinality less than $2^{\mathfrak c}$
  plural: have cardinality less than $2^{\mathfrak c}$
  plural_negation: do not have cardinality less than $2^{\mathfrak c}$
---
## Definition

A space $X$ has **cardinality less than $2^{\mathfrak c}$** if the cardinality of its underlying set
is less than that of the power set of the real line.

## Motivation

Every separable Hausdorff space has [at most $2^{\mathfrak c}$ points](../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md), and the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) has exactly that many. Requiring strictly fewer points therefore rules out copies of this compactification: a space of cardinality less than $2^{\mathfrak c}$ [does not contain $\beta\mathbb N$](../theorems/contains-beta-nat-implies-not-cardinality-less-than-2-to-c.md). Every space of [cardinality at most $\mathfrak c$](../theorems/at-most-c-implies-less-than-2-to-c.md) satisfies the condition.
