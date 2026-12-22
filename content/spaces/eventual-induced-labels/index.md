---
name: Eventually constant induced labels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.EventualInduced.nonempty}
lean:
  type: TopologyByExample.EventualInduced.Space
  module: TopologyByExample.Spaces.EventualInduced
forms:
  subject: the space of eventually constant induced labels
---
## Definition

Take sequences with entries blank or labelled by elements of the
[group $W$](../stage-induced-labels/index.md). Require that from
some index onwards all odd entries are blank and all even entries
have one common label. Give the set of sequences the topology generated
by requiring a specified label at a specified position. Take the
quotient by simultaneous left translation of the labels by $W$.

## Description

This [homogeneous](homogeneous.md), [countable](countable.md) space
is [aspherical](aspherical.md) and [acyclic](acyclic.md).
Its [fundamental group](results/fundamental-group.md) is
[finitely generated](finitely-generated-fundamental-group.md) and
[contains an involution](torsion-free-fundamental-group.md).
