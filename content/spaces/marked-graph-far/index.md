---
name: Circle with two leaves marked at a branch point and the opposite leaf
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.MarkedGraph.Double.nonempty
    lean_proof: "TopologyByExample.MarkedGraph.Double.nonempty 3"
lean:
  type: TopologyByExample.MarkedGraph.Double.Far
  module: TopologyByExample.Spaces.MarkedGraphProfiles
forms:
  subject: the circle with two leaves marked at a branch point and the opposite leaf
---
## Definition

Choose two distinct points $0,1$ on a [circle](../circle/index.md).
Attach one closed interval at $0$ and another at $1$, identifying just
one end of each interval with its attachment point. Label the free
ends $2$ and $3$ respectively. Write $X$ for this graph with its
ordinary topology.

Mark the vertices $A=\{0,3\}$. Give $X$ the topology $X[A]$ whose
open sets are the ordinary open sets missing $A$ or having countable
complement in $X$. A union meeting $A$ has a member meeting $A$.
For a finite intersection meeting $A$, every member meets $A$, so
the complement is a finite union of countable sets.

## Description

The marked branch point is [fixed by every
homeomorphism](homeomorphism-fixed-point-property.md), but a
[continuous self-map can move every point](fixed-point-property.md).
Moving the mark on the leaf to the other branch point
[permits a homeomorphism without fixed points](../../theorems/marked-graph-trichotomy.md).

The space is [path connected](path-connected.md) and
[locally connected](locally-connected.md), but [fails to be locally
path connected](locally-path-connected.md). It has
[covering dimension two](dim-at-most-one.md).
