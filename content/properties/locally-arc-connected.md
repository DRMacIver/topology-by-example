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
