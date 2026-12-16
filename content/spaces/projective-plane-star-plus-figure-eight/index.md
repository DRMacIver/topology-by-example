---
name: Star of pointed projective planes plus a figure-eight
construction:
  operator: sum
  args: [point-star-real-projective-plane, figure-eight]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PointStar (TopologyByExample.RealProjectivePlane) ⊕ TopologyByExample.FigureEight"
  module: TopologyByExample.Spaces.General.Bundle32
forms:
  subject: the star of pointed projective planes plus a figure-eight
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of the
[star of pointed projective planes](../point-star-real-projective-plane/index.md)
and a [figure-eight](../figure-eight/index.md).

## Description

The two summands have Euler characteristics $1$ and $-1$,
giving [Euler characteristic zero](euler-characteristic-zero.md).
The star prevents finite generation of both
[total homology](../../theorems/sum-finitely-generated-homology.md)
and [fundamental groups](../../theorems/sum-finitely-generated-fundamental-group.md)
in the sum.
