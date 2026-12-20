---
name: Two circles with one mark each
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.MarkedCoarsening.TwoCircles.nonempty
    lean_proof: "TopologyByExample.MarkedCoarsening.TwoCircles.nonempty {1}"
lean:
  type: "TopologyByExample.MarkedCoarsening.TwoCircles {1}"
  module: TopologyByExample.Spaces.MarkedCoarseningExamples
forms:
  subject: the two circles with one mark each
---
## Definition

Take the disjoint union $X$ of two copies of the [circle](../circle/index.md)
$S^1$. Mark $1$ on the first circle and the set $S=\{1\}$ on the second.
Write $A$ for the full set of marks. Give $X$ the topology $X[A]$
consisting of the old open sets which either miss $A$ or have countable
complement in $X$. A union meeting $A$ contains a member meeting $A$.
In a finite intersection meeting $A$, the complement is a finite union of
countable sets.

## Description

The space is [compact](compact.md) and [connected](connected.md), and its
[dimension exceeds one](dim-at-most-one.md). Interchanging the circles gives a
[homeomorphism without fixed points](homeomorphism-fixed-point-property.md).
Adding one more mark on the second circle gives the
[homeomorphism fixed-point property](../marked-circles-three/homeomorphism-fixed-point-property.md).
