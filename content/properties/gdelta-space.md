---
name: $G_\delta$ space
aliases: []
role: secondary
cross_ids:
  pi-base: P000132
lean: TopologyByExample.GDeltaSpace X
lean_invariant: TopologyByExample.GDeltaSpace.invariant
forms:
  adjective: a $G_\delta$ space
  predicate: is a $G_\delta$ space
  negation: is not a $G_\delta$ space
  plural: are $G_\delta$ spaces
  plural_negation: are not $G_\delta$ spaces
---
## Definition

A **$G_\delta$ space** is a space in which every closed set is a countable intersection of open sets. Equivalently, by taking complements, each open set is a countable union of closed sets.

## Motivation

In a [metrizable](metrizable.md) space every closed set is the intersection of the open sets of points within distance $1/n$ of it, so it is a $G_\delta$ set. This property keeps that conclusion alone. It holds in every [developable](../theorems/developable-implies-gdelta-space.md) space and in every [countable R₀](../theorems/countable-r0-implies-gdelta-space.md) space. Together with [normality](normal.md) it gives [perfect normality](../theorems/normal-gdelta-space-implies-perfectly-normal.md). The [Niemytzki plane](../spaces/niemytzki-plane/index.md) is a $G_\delta$ space that is not normal.
