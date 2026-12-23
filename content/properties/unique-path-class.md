---
name: Unique path class
aliases: [Simply connected or empty]
role: secondary
counted: false
cross_ids:
  pi-base: P000200
lean: IsEmpty X ∨ SimplyConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.uniquePathClass_iff
definition_note:
  note: >-
    For a nonempty space, uniqueness with existence of a path class for every pair
    is simple connectedness. For the empty space the condition is vacuous.
  lean: [TopologyByExample.uniquePathClass_iff]
forms:
  noun: a unique path class for each pair of points
  predicate: has a unique path class for each pair of points
  negation: lacks a unique path class for some pair of points
  plural: have a unique path class for each pair of points
  plural_negation: lack a unique path class for some pair of points
---
## Definition

A space $X$ has a **unique path class** for each pair of points if for every
$x,y \in X$ there is a path from $x$ to $y$ and any two such paths are
homotopic relative to their endpoints.

This condition holds vacuously for the [empty space](../spaces/empty-space/index.md).
For a nonempty space it is precisely [simple connectedness](simply-connected.md).

## Motivation

This property is [simple connectedness](../theorems/simply-connected-implies-unique-path-class.md) without the requirement that the space be nonempty: any two points are joined by exactly one homotopy class of paths. A [nonempty space with the property is simply connected](../theorems/nonempty-unique-path-class-implies-simply-connected.md), and the [empty space](../spaces/empty-space/index.md) is the only space on which the two notions differ. The property is convenient for spaces such as subspaces and preimages, which may turn out to be empty.
