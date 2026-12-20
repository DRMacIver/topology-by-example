---
name: Two circles with three marks
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.MarkedCoarsening.TwoCircles.nonempty
    lean_proof: "TopologyByExample.MarkedCoarsening.TwoCircles.nonempty TopologyByExample.MarkedCoarsening.TwoCircles.pair"
lean:
  type: "TopologyByExample.MarkedCoarsening.TwoCircles TopologyByExample.MarkedCoarsening.TwoCircles.pair"
  module: TopologyByExample.Spaces.MarkedCoarseningExamples
forms:
  subject: the two circles with three marks
---
## Definition

Take the disjoint union $X$ of two copies of the [circle](../circle/index.md)
$S^1$. Mark $1$ on the first circle and the set $S=\{1,-1\}$ on the second.
Write $A$ for the full set of marks. Give $X$ the topology $X[A]$
consisting of the old open sets which either miss $A$ or have countable
complement in $X$. A union meeting $A$ contains a member meeting $A$.
In a finite intersection meeting $A$, the complement is a finite union of
countable sets.

## Description

The mark on the first circle is [fixed by every
homeomorphism](homeomorphism-fixed-point-property.md). A continuous map
[can move every point](fixed-point-property.md). The space is
[compact](compact.md) and [$k_2$-Hausdorff](k2-hausdorff.md) but
[not weak Hausdorff](weak-hausdorff.md).
