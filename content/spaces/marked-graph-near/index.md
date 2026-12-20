---
name: Circle with two leaves marked at the ends of a pendant edge
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.MarkedGraph.Double.nonempty
    lean_proof: "TopologyByExample.MarkedGraph.Double.nonempty 2"
lean:
  type: TopologyByExample.MarkedGraph.Double.Near
  module: TopologyByExample.Spaces.MarkedGraphProfiles
forms:
  subject: the circle with two leaves marked at the ends of a pendant edge
---
## Definition

Choose two distinct points $0,1$ on a [circle](../circle/index.md).
Attach one closed interval at $0$ and another at $1$, identifying just
one end of each interval with its attachment point. Label the free
ends $2$ and $3$ respectively. Write $X$ for this graph with its
ordinary topology.

Mark the vertices $A=\{0,2\}$. Give $X$ the topology $X[A]$ whose
open sets are the ordinary open sets missing $A$ or having countable
complement in $X$. A union meeting $A$ has a member meeting $A$.
For a finite intersection meeting $A$, every member meets $A$, so
the complement is a finite union of countable sets.

## Description

Both ends of the same pendant edge are marked. This forces the
[fixed-point property](fixed-point-property.md). Moving the mark on
the leaf to the opposite leaf [changes the answer for continuous
maps](../../theorems/marked-graph-trichotomy.md).

The space is [path connected](path-connected.md) and
[locally connected](locally-connected.md), but [fails to be locally
path connected](locally-path-connected.md). It has
[covering dimension two](dim-at-most-one.md).
