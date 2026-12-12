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
