---
name: Has a generic point
role: secondary
cross_ids:
  pi-base: P000201
lean: TopologyByExample.HasGenericPoint X
lean_invariant: TopologyByExample.Homeomorph.hasGenericPoint_iff
definition_note:
  note: >-
    The formal definition requires a point that specialises to every point, or
    equivalently a dense singleton.
  lean: [TopologyByExample.HasGenericPoint.iff_dense]
forms:
  noun: a generic point
  predicate: has a generic point
  negation: has no generic point
  plural: have a generic point
  plural_negation: have no generic point
---
## Definition

A *generic point* of a space $X$ is a point $p$ such that $\{p\}$ is dense
in $X$. Thus $X$ **has a generic point** if some point belongs to every
nonempty open set.

## Motivation

A generic point belongs to every nonempty open set, so by itself it is a dense subset. Every space with a generic point is therefore [separable](../theorems/has-generic-point-implies-separable.md) and [hyperconnected](../theorems/has-generic-point-implies-hyperconnected.md), and it is also [contractible](../theorems/has-generic-point-implies-contractible.md). The [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) is hyperconnected but has no generic point. In a [quasi-sober](quasi-sober.md) space this cannot happen: a nonempty [quasi-sober hyperconnected space has a generic point](../theorems/quasi-sober-hyperconnected-implies-has-generic-point.md).
