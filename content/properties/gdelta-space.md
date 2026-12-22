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

Being a $G_\delta$ space (often called *perfect* in general topology) is the closed-set strengthening of having [$G_\delta$ points](gdelta-points.md), shared by all [metrizable](metrizable.md) and [developable](developable.md) spaces. Combined with [normality](normal.md), it yields [perfect normality](perfectly-normal.md), in which closed sets are precisely zero sets of continuous real-valued functions. The property is hereditary and helps separate metrizable-like behaviour from broader classes of covering and separation axioms.
