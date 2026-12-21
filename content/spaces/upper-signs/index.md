---
name: Partial signs with the upper topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.UpperSigns.nonempty}
lean:
  type: TopologyByExample.UpperSigns.Space
  module: TopologyByExample.Spaces.UpperSignsMore
forms:
  subject: the space of partial signs with the upper topology
---
## Definition

Let $E$ be the set of assignments of a sign $+$ or $-$ to each
member of an infinite coinfinite subset of $\mathbb N$. Order these partial
functions by extension and give $E$ the topology of all upward sets.
Identify each assignment with the one obtained by reversing every sign,
and give the resulting set $X$ the quotient topology.

## Description

The [fundamental group](results/fundamental-group.md) has order two.
The [higher homotopy groups vanish](aspherical.md), as one sees by
contracting the inclusion of each compact subset of $E$.
