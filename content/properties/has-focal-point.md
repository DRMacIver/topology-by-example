---
name: Has a focal point
aliases: [has a point with a unique neighbourhood]
role: secondary
cross_ids:
  pi-base: P000202
lean: TopologyByExample.HasFocalPoint X
lean_invariant: TopologyByExample.Homeomorph.hasFocalPoint_iff
definition_note:
  note: >-
    The formal definition requires a point to which every point specialises.
    This is equivalent to having only the whole space as a neighbourhood.
  lean: [TopologyByExample.HasFocalPoint.iff_unique_nhds]
forms:
  noun: a focal point
  predicate: has a focal point
  negation: has no focal point
  plural: have a focal point
  plural_negation: have no focal point
---
## Definition

A space $X$ **has a focal point** if there is a point $p$ whose only
neighbourhood is $X$. Equivalently, $p$ belongs to every nonempty closed
subset of $X$, since the complements of such sets are the proper open sets.

## Motivation

A focal point is a maximum element in the specialisation preorder (dual to a [generic point](has-generic-point.md)), forcing every nonempty closed set to contain it. Every space with a focal point is automatically [compact](compact.md) and [ultraconnected](ultraconnected.md), while no [T₁](t1.md) space with more than one point can have one. Examples such as the excluded point topology and the Sierpiński space make focal points a simple source of compact, highly connected non-T₁ spaces.
