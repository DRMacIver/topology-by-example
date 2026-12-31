---
name: Seven-sphere
aliases: ['$S^7$', unit octonions]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SevenSphere.nonempty}
lean:
  type: "TopologyByExample.EuclSphere 7"
  module: TopologyByExample.Spaces.SevenSphere.Sphere
forms:
  subject: the seven-sphere
---
## Definition

The **seven-sphere** is the unit sphere
$$
S^7=\{x\in\mathbb R^8:x_0^2+\cdots+x_7^2=1\}
$$
with the subspace topology.

## Description

Multiplication of unit octonions makes $S^7$ an [H-space](h-space.md)
with a two-sided identity. Yet the seven-sphere
[admits no topological group structure](admits-topological-group-structure.md).
It is a [compact](compact.md), [simply connected](simply-connected.md),
[homogeneous](homogeneous.md) [CW-complex](cw-complex.md). Its antipodal
map is a [homeomorphism without a fixed point](homeomorphism-fixed-point-property.md).
