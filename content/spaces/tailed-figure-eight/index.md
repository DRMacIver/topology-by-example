---
name: Figure-eight with a tail
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TailedFigureEight
  module: TopologyByExample.Spaces.CWThetaProductsCircle
forms:
  subject: the figure-eight with a tail
---
## Definition

Attach one endpoint of the [unit interval](../unit-interval/index.md)
to the common vertex of the two circles of the [figure-eight](../figure-eight/index.md),
giving the union the quotient topology.

## Description

Collapsing the tail gives a homotopy equivalence to the figure-eight.
The two loops generate a [nonabelian fundamental group](abelian-fundamental-group.md).
