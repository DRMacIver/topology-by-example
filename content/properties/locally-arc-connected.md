---
name: Locally arc connected
role: secondary
cross_ids:
  pi-base: P000096
lean: TopologyByExample.LocallyArcConnectedSpace X
lean_invariant: TopologyByExample.EmbeddedArcs.local_iff
forms:
  adjective: locally arc connected
  predicate: is locally arc connected
  negation: is not locally arc connected
  plural: are locally arc connected
  plural_negation: are not locally arc connected
---
## Definition

A space is **locally arc connected** if every open
neighbourhood of each point $x$ contains an open neighbourhood of $x$
that is [arc connected](arc-connected.md) in its
subspace topology. Equivalently, the open arc connected
sets form a base for the topology.

## Motivation

This is the local form of [arc connectedness](arc-connected.md): each point has arbitrarily small open neighbourhoods in which any two points are joined by an embedded arc. It implies [local injective path connectedness](../theorems/locally-arc-connected-implies-locally-injectively-path-connected.md), and in [Hausdorff](../theorems/locally-injectively-path-connected-t2-implies-locally-arc-connected.md) spaces the two are equivalent. In fact every [locally path connected weak Hausdorff space is locally arc connected](../theorems/locally-path-connected-weak-hausdorff-implies-locally-arc-connected.md). In general they differ: the [indiscrete topology on the reals](../spaces/indiscrete-reals/index.md) is locally injectively path connected but contains no arcs.
