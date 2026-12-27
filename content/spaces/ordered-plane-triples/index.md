---
name: 'Ordered triples of distinct points in the plane'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OrderedPlaneTriples.nonempty}
lean:
  type: TopologyByExample.OrderedPlaneTriples
  module: TopologyByExample.Spaces.OrderedPlaneTriples
forms:
  subject: the space of ordered triples of distinct points in the plane
---
## Definition

The **space of ordered triples of distinct points in the plane** is
$$
F_3(\mathbb C)=\{(a,b,d)\in\mathbb C^3:a\ne b,\ b\ne d,\ a\ne d\},
$$
with the subspace topology.

## Description

A [change of coordinates](results/coordinates.md) separates the shape
of a triple from its position, scale and orientation. The shape runs
through the [twice-punctured plane](../twice-punctured-plane/index.md).
The orientation supplies a circle factor. Together they account for
the [pure braid group on three strands](results/pure-braids.md)
and the [two independent classes in degree two](results/betti.md).
