---
name: Integer-punctured plane
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IntegerPuncturedPlane.Space
  module: TopologyByExample.Theorems.MetricAndDimension.Bundle09
forms:
  subject: the integer-punctured plane
---
## Definition

Delete all the points $(n,0)$ with $n\in\mathbb Z$ from the
[Euclidean plane](../plane/index.md), keeping the subspace topology.

## Description

The resulting space is a [path-connected](path-connected.md)
[surface](topological-manifold.md) with [no cut point](has-cut-point.md).
Labelling the gaps between successive punctures gives a
[surjection from the fundamental group onto any countable group](results/fundamental-group-quotients.md).
In particular, the fundamental group is
[nonabelian](abelian-fundamental-group.md) and
[infinitely generated](finitely-generated-fundamental-group.md).
