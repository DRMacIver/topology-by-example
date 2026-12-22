---
name: Cardinality less than $2^{\mathfrak c}$
aliases: []
role: secondary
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

Every [separable](separable.md) [Hausdorff](t2.md) space has cardinality at most $2^{\mathfrak{c}}$, with the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) attaining that bound. Requiring cardinality strictly less than $2^{\mathfrak{c}}$ separates smaller spaces from maximal separable Hausdorff spaces and interacts with cardinal-invariant arguments such as Jones's lemma, which bounds the size of closed discrete subsets in separable normal spaces.
