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

This property localises [connectedness by embedded arcs](embedded-arc-connected.md), asking that arbitrarily small open neighbourhoods of each point allow any two distinct points to be joined by an embedded copy of the unit interval. It strengthens [local path-connectedness](locally-path-connected.md) and [local arc-connectedness](locally-arc-connected.md) by insisting that the connecting arcs be topological embeddings rather than merely continuous injections. For [Hausdorff](t2.md) spaces the distinction between continuous injections and embeddings of the unit interval disappears, so the property is primarily of interest in non-Hausdorff settings.
