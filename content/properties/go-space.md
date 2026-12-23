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

Generalised ordered spaces are precisely the subspaces of [linearly orderable](linearly-orderable.md) spaces, forming the natural hereditary closure of order topologies. Unlike linearly orderable spaces, the class of GO-spaces includes spaces such as the Sorgenfrey line and the Michael line, which are key counterexamples in normality and paracompactness theory. Every GO-space is [monotonically normal](monotonically-normal.md) and [collectionwise normal](collectionwise-normal.md), making the class a central benchmark in order-theoretic and generalised metric topology.
