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

A focal point belongs to every nonempty closed set, so its only neighbourhood is the whole space. This makes many properties immediate: such a space is [compact](../theorems/has-focal-point-implies-compact.md), [ultraconnected](../theorems/has-focal-point-implies-ultraconnected.md) and [contractible](../theorems/has-focal-point-implies-contractible.md). Conversely, a nonempty compact ultraconnected space [has a focal point](../theorems/compact-ultraconnected-implies-has-focal-point.md). The notion is dual to that of a [generic point](has-generic-point.md), which belongs to every nonempty open set.
