---
name: Locally connected by embedded arcs
role: secondary
cross_ids:
  pi-base: P000096
lean: TopologyByExample.LocallyArcConnectedSpace X
lean_invariant: TopologyByExample.EmbeddedArcs.local_iff
forms:
  adjective: locally connected by embedded arcs
  predicate: is locally connected by embedded arcs
  negation: is not locally connected by embedded arcs
  plural: are locally connected by embedded arcs
  plural_negation: are not locally connected by embedded arcs
---
## Definition

A space is **locally connected by embedded arcs** if every open
neighbourhood of each point $x$ contains an open neighbourhood of $x$
that is [connected by embedded arcs](embedded-arc-connected.md) in its
subspace topology. Equivalently, open sets connected by embedded arcs
form a base for the topology.
