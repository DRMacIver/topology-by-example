---
name: Two circles with a single mark
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.MarkedCoarsening.TwoCircles.nonempty
    lean_proof: "TopologyByExample.MarkedCoarsening.TwoCircles.nonempty ∅"
lean:
  type: "TopologyByExample.MarkedCoarsening.TwoCircles ∅"
  module: TopologyByExample.Spaces.MarkedCoarseningExamples
forms:
  subject: the two circles with a single mark
---
## Definition

Take the disjoint union $X$ of two copies of the [circle](../circle/index.md)
$S^1$. Mark $1$ on the first circle and the set $S=\varnothing$ on the second.
Write $A$ for the full set of marks. Give $X$ the topology $X[A]$
consisting of the old open sets which either miss $A$ or have countable
complement in $X$. A union meeting $A$ contains a member meeting $A$.
In a finite intersection meeting $A$, the complement is a finite union of
countable sets.

## Description

The space is [connected](connected.md) and [locally connected](locally-connected.md)
but [not path connected](path-connected.md). It has the [fixed-point
property](fixed-point-property.md). Marking one point on each circle permits a
[homeomorphism without fixed points](../marked-circles-two/homeomorphism-fixed-point-property.md)
while [preserving maps from compact Hausdorff spaces](../../theorems/marked-coarsening-probes.md).
