---
name: Contains a copy of $\beta\mathbb{N}$
aliases: [Contains βN]
role: secondary
lean: TopologyByExample.ContainsBetaNat X
lean_invariant: TopologyByExample.Homeomorph.containsBetaNat_iff
forms:
  noun: a copy of $\beta\mathbb{N}$
  predicate: contains a copy of $\beta\mathbb{N}$
  negation: does not contain a copy of $\beta\mathbb{N}$
  plural: contain a copy of $\beta\mathbb{N}$
  plural_negation: do not contain a copy of $\beta\mathbb{N}$
---
## Definition

A space $X$ **contains a copy of $\beta\mathbb{N}$** if there is a topological
embedding of the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md)
$\beta\mathbb{N}$ into $X$.

## Motivation

The [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) is separable and compact, yet has cardinality $2^{\mathfrak c}$ and no nontrivial convergent sequences. A space containing a copy of it is therefore far from metrizable: it does not have [countable tightness](../theorems/contains-beta-nat-implies-not-countable-tightness.md), its [points are not all $G_\delta$ sets](../theorems/contains-beta-nat-implies-not-gdelta-points.md), and it is not [completely normal](../theorems/contains-beta-nat-implies-not-completely-normal.md). Among [dyadic](dyadic.md) spaces a copy is present as soon as the weight is large: every [dyadic space of weight greater than $\mathfrak c$](../theorems/dyadic-not-weight-at-most-c-implies-contains-beta-nat.md) does.
