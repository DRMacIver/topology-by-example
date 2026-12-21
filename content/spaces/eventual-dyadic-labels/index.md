---
name: Eventually constant labels in the dyadic double group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.EventualDyadic.nonempty}
  - {condition: finite-rational-homology, status: lean, lean: TopologyByExample.EventualDyadic.finiteRational}
lean:
  type: TopologyByExample.EventualDyadic.Space
  module: TopologyByExample.Spaces.EventualDyadic
forms:
  subject: the space of eventually constant labels in the dyadic double group
---
## Definition

Take sequences with entries blank or labelled by elements of the
[fundamental group $W$ of the dyadic double](../dyadic-double/index.md). Require that from
some index onwards all odd entries are blank and all even entries
have one common label. Give the set of sequences the topology generated
by requiring a specified label at a specified position. Take the
quotient by simultaneous left translation of the labels by $W$.

## Description

This [countable](countable.md), [homogeneous](homogeneous.md) space
is [ultraconnected](ultraconnected.md) and [aspherical](aspherical.md).
Its [fundamental group](results/fundamental-group.md) is
[finitely generated](finitely-generated-fundamental-group.md), but its
[second homology](finitely-generated-homology.md) is not.
