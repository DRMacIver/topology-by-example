---
name: GO-space
aliases: [generalized ordered space, suborderable]
role: secondary
cross_ids:
  pi-base: P000154
lean: TopologyByExample.GeneralizedOrderedSpace X
lean_invariant: TopologyByExample.Homeomorph.generalizedOrdered_iff
forms:
  adjective: GO-space
  predicate: is a GO-space
  negation: is not a GO-space
  plural: are GO-spaces
  plural_negation: are not GO-spaces
---
## Definition

A **GO-space** is a [T₁](t1.md) space admitting a linear order in which each
point has a base of convex neighbourhoods. A subset $V$ is convex for this order
if $x,z\in V$ and $x\le y\le z$ imply $y\in V$.

## Motivation

Generalised ordered spaces are the subspaces of [linearly orderable](../theorems/linearly-orderable-implies-go-space.md) spaces. The wider class is needed because linear orderability is not inherited by subspaces: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is a generalised ordered space but is not linearly orderable. Every generalised ordered space is [monotonically normal](../theorems/go-space-implies-monotonically-normal.md). For [compact](../theorems/compact-go-space-implies-linearly-orderable.md) spaces and for [connected](../theorems/go-space-connected-implies-linearly-orderable.md) ones the two properties agree.
